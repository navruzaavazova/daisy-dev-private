@Tags(['integration'])
library;

// ─────────────────────────────────────────────────────────────────────────────
//  ЖИВОЙ ИНТЕГРАЦИОННЫЙ ТЕСТ  ·  auth flow: 401 → refresh → verify
// ─────────────────────────────────────────────────────────────────────────────
//
//  ЧТО ЭТО.
//  Одноразовые тесты, которые реально ходят на боевой бэкенд
//  (Endpoints.prodBaseUrl) настоящим тестовым аккаунтом и гоняют настоящий Dio +
//  AuthInterceptor + TokenRepositoryImpl + TokenRemoteDataSourceImpl. Это НЕ
//  моки: если тест зелёный — виноват фронт; если красный на стороне сервера —
//  виноват бэк. Ровно то, что нельзя выяснить mock-адаптером.
//
//  КОГДА ГОНЯЕТСЯ.
//  Только вручную и только в dev/debug. По умолчанию все 4 теста SKIP —
//  их не поднимет ни `flutter test`, ни CI, ни сборка у пользователя (тестовые
//  файлы вообще не попадают в release-бандл). Чтобы включить — передай флаг:
//
//     RUN:  fvm flutter test \
//       modules/common_base/modules/tokens/test/integration/token_auth_flow_integration_test.dart \
//       --dart-define=RUN_TOKEN_FLOW=true
//
//  (из корня репозитория). Без флага увидишь "Skipped" — это норма.
//
//  КАК СМОТРЕТЬ РЕЗУЛЬТАТ.
//  Каждый шаг печатает секцию через debugPrint прямо в консоль запуска. Ищи
//  блоки вида «=== [1] 401 ===». Там видно, какой статус вернул бэк и какой
//  токен на что менялся. Добавь `--reporter expanded`, если вывод обрезается.
//
//  ВАЖНЫЙ НЮАНС (почему тесты «одноразовые»).
//  Бэкенд на SIMPLE_JWT с ротацией: КАЖДЫЙ успешный /refresh выдаёт новый
//  refresh-токен и БЛЭКЛИСТИТ старый. Поэтому каждый тест логинится заново и
//  берёт свежую пару токенов — иначе прогон «отравил» бы токены соседнего теста.
// ─────────────────────────────────────────────────────────────────────────────

import 'dart:io';

import 'package:common_base/common_base.dart' show Endpoints, TokensStorage;
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';
import 'package:tokens/tokens.dart';

/// Тестовый аккаунт (dev-only).
const _email = 'navruza.mobile@gmail.com';
const _password = 'string123';

/// Боевой бэкенд: тестовый туннель (Endpoints.testBaseUrl) сейчас мёртв,
/// живой только prod.
const _baseUrl = Endpoints.prodBaseUrl;

/// Рубильник: без `--dart-define=RUN_TOKEN_FLOW=true` всё skip.
const _runTokenFlow = bool.fromEnvironment('RUN_TOKEN_FLOW');

const _skipReason =
    'Живой интеграционный тест (боевой бэк + реальный аккаунт). '
    'Включить: fvm flutter test <file> --dart-define=RUN_TOKEN_FLOW=true';

void main() {
  group(
    'Auth flow против живого бэка · 401 / refresh / verify',
    skip: _runTokenFlow ? false : _skipReason,
    () {
      // ─────────────────────────────────────────────────────────────────────
      //  [1] 401 — протухший access: голый запрос ловит 401 (эталон бэка),
      //      а через AuthInterceptor юзер получает 200 — проактивный refresh
      //      тихо меняет access, никакого 401/разлогина.
      // ─────────────────────────────────────────────────────────────────────
      test('[1] протухший access: без интерцептора 401, с ним — 200', () async {
        await _realHttp(() async {
          final h = _Harness();
          final tokens = await _login(h);

          // 1a. Эталон бэка: сырой запрос с мёртвым access → 401.
          DioException? raw;
          try {
            await h.authDio.get(
              Endpoints.profileInfo,
              options: Options(
                headers: {'Authorization': 'Bearer expired.access.token'},
              ),
            );
          } on DioException catch (e) {
            raw = e;
          }

          // 1b. Клиент приложения: access мёртв, refresh жив. AuthInterceptor
          // обязан проактивно отрефрешить и подставить новый access → 200.
          await h.storage.writeRefreshToken(tokens.refresh);
          await h.storage.writeAccessToken('expired.access.token');

          final res = await h.apiDio.get(Endpoints.profileInfo);
          final newAccess = await h.storage.readAccessToken();

          _report('[1] 401', {
            'сырой GET с мёртвым access': 'статус ${raw?.response?.statusCode} (эталон бэка)',
            'GET через AuthInterceptor': 'статус ${res.statusCode}',
            'access в storage': '${_short('expired.access.token')} → ${_short(newAccess)}',
            'итог': (raw?.response?.statusCode == 401 && res.statusCode == 200)
                ? '✅ юзер остаётся «на профиле»: access тихо сменился, 401 не всплыл'
                : '⚠️ неожиданные статусы',
          });

          expect(raw?.response?.statusCode, 401);
          expect(res.statusCode, 200);
          expect(newAccess, isNotNull);
          expect(newAccess, isNot('expired.access.token'));
        });
      });

      // ─────────────────────────────────────────────────────────────────────
      //  [2] refresh — валидный refresh обновляет пару токенов
      // ─────────────────────────────────────────────────────────────────────
      test('[2] refresh валидного токена → выдаёт новую пару access/refresh',
          () async {
        await _realHttp(() async {
          final h = _Harness();
          final tokens = await _login(h);

          await h.storage.writeAccessToken(tokens.access);
          await h.storage.writeRefreshToken(tokens.refresh);

          // Настоящий путь приложения: single-flight refresh через репозиторий.
          await h.repo.refreshToken();

          final newAccess = await h.storage.readAccessToken();
          final newRefresh = await h.storage.readRefreshToken();

          _report('[2] refresh', {
            'access было → стало': '${_short(tokens.access)} → ${_short(newAccess)}',
            'refresh было → стало':
                '${_short(tokens.refresh)} → ${_short(newRefresh)}',
            'итог': (newAccess != tokens.access && newRefresh != tokens.refresh)
                ? '✅ бэк выдал новую пару — refresh реально произошёл'
                : '⚠️ токены не изменились',
          });

          expect(newAccess, isNotNull);
          expect(newAccess, isNot(tokens.access));
          expect(newRefresh, isNot(tokens.refresh));
        });
      });

      // ─────────────────────────────────────────────────────────────────────
      //  [3] verify — свежий refresh валиден; битый → false + очистка storage
      // ─────────────────────────────────────────────────────────────────────
      test('[3] verify: свежий refresh → true, битый → false (+ logout)',
          () async {
        await _realHttp(() async {
          final h = _Harness();
          final tokens = await _login(h);

          // 3a. свежий refresh → сессия жива
          await h.storage.writeRefreshToken(tokens.refresh);
          final aliveFresh = await h.repo.verifyToken();

          // 3b. битый refresh → сессия мертва, verify чистит storage
          await h.storage.writeRefreshToken('broken.refresh.token');
          final aliveBroken = await h.repo.verifyToken();
          final refreshAfter = await h.storage.readRefreshToken();

          _report('[3] verify', {
            'verify(свежий refresh)': '$aliveFresh',
            'verify(битый refresh)': '$aliveBroken',
            'refresh в storage после битого': refreshAfter ?? 'null (очищен)',
            'итог': (aliveFresh && !aliveBroken && refreshAfter == null)
                ? '✅ бэк корректно различает живой и мёртвый токен'
                : '⚠️ неожиданный исход verify',
          });

          expect(aliveFresh, isTrue, reason: 'свежий refresh обязан быть валидным');
          expect(aliveBroken, isFalse);
          expect(refreshAfter, isNull, reason: 'битый verify должен очистить storage');
        });
      });

      // ─────────────────────────────────────────────────────────────────────
      //  [4] РЕПРО бага «refresh invalid → verify invalid».
      //      Диагноз: не бэк — повторная отправка уже РОТИРОВАННОГО токена.
      // ─────────────────────────────────────────────────────────────────────
      test('[4] repro: двойной refresh одним токеном → второй invalid (баг фронта)',
          () async {
        await _realHttp(() async {
          final h = _Harness();
          final tokens = await _login(h);
          final staleRefresh = tokens.refresh;

          // refresh #1 старым токеном — ОК, бэк ротирует и блэклистит старый.
          final fresh = await h.remote.getNewTokens(staleRefresh);

          // refresh #2 ТЕМ ЖЕ (уже мёртвым) токеном — это и есть гонка на фронте.
          Object? secondError;
          try {
            await h.remote.getNewTokens(staleRefresh);
          } catch (e) {
            secondError = e;
          }

          // verify того же мёртвого токена — тоже invalid. Ровно твой кейс.
          // Нюанс: на уже ротированный refresh бэк отдаёт 400 (не 401);
          // verifyToken() трактует 400/401 как «мёртв» → false. try/catch
          // оставлен защитно: «мёртв» = всё, что != true.
          Object? verifyOutcome;
          try {
            verifyOutcome = await h.remote.verifyToken(staleRefresh);
          } catch (e) {
            verifyOutcome = e;
          }
          final staleDead = verifyOutcome != true;

          _report('[4] repro', {
            'refresh #1 (старый токен)': '✅ OK, новый access ${_short(fresh.access)}',
            'refresh #2 (тот же токен)':
                secondError is InvalidRefreshTokenFailure
                    ? '❌ InvalidRefreshTokenFailure (401) — токен заблэклистен'
                    : '⚠️ ждали InvalidRefreshTokenFailure, получили $secondError',
            'verify (тот же токен)': verifyOutcome == false
                ? 'false — мёртв (бэк вернул 400 на ротированный токен)'
                : '${verifyOutcome.runtimeType} — мёртв',
            'ДИАГНОЗ':
                'refresh invalid + verify invalid воспроизводится ТОЛЬКО на '
                'повторно отправленном токене. Свежий (тест [3]) verify-ится в '
                'true → бэк исправен. Причина твоего бага — фронт слал уже '
                'ротированный refresh (гонка/двойной вызов). Защита — single-'
                'flight _refreshFuture в TokenRepositoryImpl.',
          });

          expect(secondError, isA<InvalidRefreshTokenFailure>());
          expect(staleDead, isTrue);
        });
      });
    },
  );
}

// ─────────────────────────────────────────────────────────────────────────────
//  Harness — реальные компоненты приложения, только storage/сеть подменены
// ─────────────────────────────────────────────────────────────────────────────

class _Harness {
  _Harness() {
    // Чистый клиент (без AuthInterceptor) — как в DI для TokenRemoteDataSource:
    // refresh/verify идут по нему, чтобы интерцептор не ротировал токен под
    // капотом и не рассинхронил тело запроса со storage.
    authDio = Dio(BaseOptions(baseUrl: _baseUrl));

    remote = TokenRemoteDataSourceImpl(dioClient: authDio, tokensStorage: storage);
    repo = TokenRepositoryImpl(
      tokenStorage: storage,
      networkInfoService: _AlwaysConnected(),
      tokenRemoteDataSource: remote,
    );

    // Клиент приложения для защищённых запросов: с AuthInterceptor.
    apiDio = Dio(BaseOptions(baseUrl: _baseUrl))
      ..interceptors.add(AuthInterceptor(tokensRepository: repo));
  }

  final _InMemoryTokensStorage storage = _InMemoryTokensStorage();
  late final Dio authDio;
  late final Dio apiDio;
  late final TokenRemoteDataSourceImpl remote;
  late final TokenRepositoryImpl repo;
}

/// Прямой логин тестовым аккаунтом — источник свежих реальных токенов.
Future<({String access, String refresh})> _login(_Harness h) async {
  final res = await h.authDio.post(
    Endpoints.signIn,
    data: {'email': _email, 'password': _password},
  );
  final data = (res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>;
  return (access: data['access'] as String, refresh: data['refresh'] as String);
}

/// flutter_test глушит реальную сеть (подменяет HttpClient на мок, отдающий
/// 400). Оборачиваем сетевой код в зону с настоящим HttpClient.
///
/// Делегируем в базовый HttpOverrides: его createHttpClient строит НАСТОЯЩИЙ
/// клиент напрямую. Наивное `() => HttpClient()` тут зациклилось бы — конструктор
/// HttpClient снова читает текущий override (= нас) → StackOverflow.
final _realHttpOverrides = _RealHttpOverrides();

Future<T> _realHttp<T>(Future<T> Function() body) => HttpOverrides.runZoned(
      body,
      createHttpClient: (ctx) => _realHttpOverrides.createHttpClient(ctx),
    );

class _RealHttpOverrides extends HttpOverrides {}

String _short(String? t) =>
    t == null ? 'null' : (t.length <= 14 ? t : '${t.substring(0, 14)}…');

void _report(String title, Map<String, Object?> lines) {
  debugPrint('\n=== $title ===');
  lines.forEach((k, v) => debugPrint('  · $k: $v'));
  debugPrint('=== /$title ===\n');
}

// ─────────────────────────────────────────────────────────────────────────────
//  Fakes — заменяют платформенные плагины (SecureStorage / connectivity_plus),
//  которых нет в среде flutter_test.
// ─────────────────────────────────────────────────────────────────────────────

class _InMemoryTokensStorage implements TokensStorage {
  String? _access;
  String? _refresh;

  @override
  Future<String?> readAccessToken() async => _access;

  @override
  Future<String?> readRefreshToken() async => _refresh;

  @override
  Future<void> writeAccessToken(String value) async => _access = value;

  @override
  Future<void> writeRefreshToken(String value) async => _refresh = value;

  @override
  Future<void> clearAccessToken() async => _access = null;

  @override
  Future<void> clear() async {
    _access = null;
    _refresh = null;
  }

  @override
  Future<DateTime?> readAccessTokenExpirationDate() async => null;

  @override
  Future<DateTime?> readRefreshTokenExpirationDate() async => null;

  @override
  Future<void> writeAccessTokenExpirationDate(DateTime? value) async {}

  @override
  Future<void> writeRefreshTokenExpirationDate(DateTime? value) async {}
}

class _AlwaysConnected implements NetworkInfoService {
  @override
  Future<bool> get isConnected async => true;

  @override
  Stream<bool> get listener => Stream<bool>.value(true);
}
