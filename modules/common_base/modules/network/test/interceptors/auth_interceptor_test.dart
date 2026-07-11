import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';
import 'package:tokens/tokens.dart';

class _MockTokenRepository extends Mock implements TokenRepository {}

/// Захватывает уходящий запрос и отвечает 200 — сеть не нужна.
class _CapturingAdapter implements HttpClientAdapter {
  RequestOptions? captured;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    captured = options;
    return ResponseBody.fromString(
      '{}',
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late _MockTokenRepository tokenRepository;
  late _CapturingAdapter adapter;
  late Dio dio;

  setUp(() {
    tokenRepository = _MockTokenRepository();
    adapter = _CapturingAdapter();
    dio = Dio(BaseOptions(baseUrl: 'https://test.local'))
      ..httpClientAdapter = adapter
      ..interceptors.add(AuthInterceptor(tokensRepository: tokenRepository));
  });

  void stubTokens({
    required bool accessValid,
    required bool refreshValid,
    String? access,
  }) {
    when(() => tokenRepository.isAccessTokenValid()).thenAnswer((_) async => accessValid);
    when(() => tokenRepository.isRefreshTokenValid()).thenAnswer((_) async => refreshValid);
    when(() => tokenRepository.getAccessToken()).thenAnswer((_) async => access);
  }

  group('AuthInterceptor · проактивный refresh', () {
    test('access валиден → refresh не вызывается, header подставлен', () async {
      stubTokens(accessValid: true, refreshValid: true, access: 'valid-access');

      await dio.get<void>('/any');

      expect(adapter.captured?.headers['Authorization'], 'Bearer valid-access');
      verifyNever(() => tokenRepository.refreshToken());
    });

    test('access истёк, refresh жив → refresh вызван, header с новым access', () async {
      stubTokens(accessValid: false, refreshValid: true, access: 'old-access');
      when(() => tokenRepository.refreshToken()).thenAnswer((invocation) async {
        // После refresh storage отдаёт уже новый access.
        when(() => tokenRepository.getAccessToken()).thenAnswer((_) async => 'new-access');
      });

      await dio.get<void>('/any');

      verify(() => tokenRepository.refreshToken()).called(1);
      expect(adapter.captured?.headers['Authorization'], 'Bearer new-access');
    });

    test('access и refresh истекли → refresh не вызывается (нечем)', () async {
      stubTokens(accessValid: false, refreshValid: false, access: 'expired-access');

      await dio.get<void>('/any');

      verifyNever(() => tokenRepository.refreshToken());
      // Запрос всё равно уходит: 401 обработает реактивная ветка.
      expect(adapter.captured?.headers['Authorization'], 'Bearer expired-access');
    });

    test('refresh упал → запрос не блокируется, уходит со старым access', () async {
      stubTokens(accessValid: false, refreshValid: true, access: 'old-access');
      when(() => tokenRepository.refreshToken()).thenThrow(const NoConnectionFailure());

      final response = await dio.get<void>('/any');

      expect(response.statusCode, 200);
      expect(adapter.captured?.headers['Authorization'], 'Bearer old-access');
    });

    test('токенов нет → запрос без Authorization header', () async {
      stubTokens(accessValid: false, refreshValid: false, access: null);

      await dio.get<void>('/any');

      expect(adapter.captured?.headers.containsKey('Authorization'), isFalse);
    });
  });
}
