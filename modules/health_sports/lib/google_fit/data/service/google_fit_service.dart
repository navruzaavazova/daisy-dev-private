import 'dart:io';

import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';
import 'package:talker/talker.dart';

/// Доменный статус Health Connect — чтобы presentation не тянул типы плагина.
enum HealthConnectAvailability {
  available,

  /// Провайдера нет: до Android 14 это отдельное приложение из Play, а на части
  /// прошивок (MIUI/HyperOS) его нет вовсе.
  notInstalled,

  /// Провайдер есть, но версия старая — нужен апдейт из Play.
  updateRequired,
}

/// Прочитать Health Connect не удалось — это НЕ то же самое, что «данных нет».
///
/// Разница принципиальна для [HealthBackendSyncService]: на пустом результате
/// он считает прогон успешным и двигает `lastSyncAt`. Если под пустотой
/// пряталась ошибка чтения, окно теряется навсегда — перехлёст следующего
/// прогона всего два часа.
class HealthConnectReadFailure implements Exception {
  const HealthConnectReadFailure(this.message);

  final String message;

  @override
  String toString() => 'HealthConnectReadFailure: $message';
}

class GoogleFitService {
  GoogleFitService({required Talker logger}) : _logger = logger;

  final Talker _logger;
  final Health _health = Health();

  bool _configured = false;

  /// Типы, которые читаем, — один список и для импорта на бэкенд, и для
  /// дашборда: раньше их было два, дословно совпадающих.
  ///
  /// Стадий сна (DEEP / LIGHT / REM / AWAKE / OUT_OF_BED / UNKNOWN) здесь нет
  /// намеренно. Health Connect отдаёт их как подотрезки той же
  /// `SleepSessionRecord`, из которой получаются `SLEEP_ASLEEP` и
  /// `SLEEP_SESSION`, — потребителям (см. [pickSleepType]) они не нужны, а
  /// каждый лишний тип стоит отдельного роундтрипа через канал.
  static const _types = <HealthDataType>[
    HealthDataType.STEPS,
    HealthDataType.HEART_RATE,
    HealthDataType.WORKOUT,
    HealthDataType.SLEEP_ASLEEP,
    HealthDataType.SLEEP_SESSION,
    HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
    HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
    HealthDataType.RESPIRATORY_RATE,
    HealthDataType.TOTAL_CALORIES_BURNED,
    HealthDataType.ACTIVE_ENERGY_BURNED,
    HealthDataType.SPEED,
    HealthDataType.DISTANCE_DELTA,
  ];

  /// Ключевой тип для проверки «подключён ли аккаунт»: он всегда входит в
  /// запрос разрешений, и по нему грант однозначен.
  static const _coreTypes = <HealthDataType>[HealthDataType.STEPS];

  static List<HealthDataAccess> _readAccess(List<HealthDataType> types) =>
      List<HealthDataAccess>.filled(types.length, HealthDataAccess.READ);

  /// Плагин требует configure() до любого обращения — иначе deviceId пустой.
  Future<void> _ensureConfigured() async {
    if (_configured) return;
    await _health.configure();
    _configured = true;
  }

  /// Без этой проверки любой вызов плагина на устройстве без Health Connect
  /// бросает UnsupportedError.
  Future<HealthConnectAvailability> checkAvailability() async {
    await _ensureConfigured();
    final status = await _health.getHealthConnectSdkStatus();
    return switch (status) {
      HealthConnectSdkStatus.sdkAvailable => HealthConnectAvailability.available,
      HealthConnectSdkStatus.sdkUnavailableProviderUpdateRequired =>
        HealthConnectAvailability.updateRequired,
      _ => HealthConnectAvailability.notInstalled,
    };
  }

  /// На iOS плагин рапортует Health Connect как доступный (его там нет по
  /// определению), поэтому платформу проверяем сами: иначе сервис пошёл бы
  /// читать HealthKit и выдавать его данные за Google Fit.
  Future<bool> isAvailable() async {
    if (!Platform.isAndroid) return false;
    await _ensureConfigured();
    return _health.isHealthConnectAvailable();
  }

  /// Открывает Play Store на странице Health Connect — и для установки, и для
  /// обновления устаревшего провайдера.
  Future<void> installHealthConnect() => _health.installHealthConnect();

  /// Проверка «подключён ли Google Fit» по ключевому типу (STEPS). Полный
  /// список типов для этого не годится: один невыданный необязательный тип
  /// заставит hasPermissions вернуть false, хотя аккаунт реально подключён.
  Future<bool> hasCorePermissions() async {
    if (!await isAvailable()) return false;
    final granted = await _health.hasPermissions(
      _coreTypes,
      permissions: _readAccess(_coreTypes),
    );
    return granted == true;
  }

  Future<bool> requestPermissions() async {
    if (!await isAvailable()) return false;

    // Google Fit тоже через этот метод работает
    return _health.requestAuthorization(
      _types,
      permissions: _readAccess(_types),
    );
  }

  /// Без границ отдаёт последние сутки. Синк с бэкендом передаёт своё окно —
  /// от прошлой успешной отправки, чтобы не перечитывать уже залитое.
  ///
  /// Бросает [HealthConnectReadFailure], если источник недоступен или чтение
  /// провалилось целиком.
  Future<List<ActivityHealthRecord>> fetchHealthData({
    DateTime? startTime,
    DateTime? endTime,
  }) {
    return _fetchHealthData(startTime: startTime, endTime: endTime);
  }

  Future<HealthDashboardMetrics> fetchDashboardMetrics() async {
    final records = await _fetchHealthData(startTime: _startOfToday());

    return HealthDashboardMetrics.fromRecords(
      sourceName: 'Google Fit',
      records: records,
    );
  }

  Future<List<ActivityHealthRecord>> _fetchHealthData({
    DateTime? startTime,
    DateTime? endTime,
  }) async {
    if (!await isAvailable()) {
      throw const HealthConnectReadFailure('Health Connect is not available');
    }

    final now = DateTime.now();
    final start = startTime ?? now.subtract(const Duration(days: 1));
    final end = endTime ?? now;

    final data = <HealthDataPoint>[];
    var failed = 0;

    // Читаем по одному типу, а не пачкой, ровно ради изоляции: отозванный на
    // конкретный тип грант или неподдерживаемая прошивкой запись роняют
    // только свой тип, остальные доезжают.
    for (final type in _types) {
      try {
        final items = await _health.getHealthDataFromTypes(
          startTime: start,
          endTime: end,
          types: [type],
        );
        data.addAll(items);
      } catch (e, st) {
        failed++;
        _logger.handle(e, st, '[google_fit] read ${type.name} failed');
      }
    }

    // Упало всё — это отказ источника, а не «сегодня нечего показать»:
    // провайдер лёг или обновляется, и плагин бросает UnsupportedError. Молча
    // вернуть пустой список нельзя, иначе движок синка запишет прогон в
    // успешные и сдвинет курсор мимо непрочитанных данных.
    //
    // Отзыв гранта сюда НЕ попадает: Health Connect на невыданный тип отдаёт
    // пустой список, а не ошибку (HealthDataReader фильтрует типы по
    // getGrantedPermissions). От этого страхует гейт hasPermission() в движке
    // синка — без гранта на STEPS прогон вообще не начнётся.
    if (failed == _types.length) {
      throw HealthConnectReadFailure(
        'all ${_types.length} health data types failed to read',
      );
    }

    return data
        .map(
          (e) => ActivityHealthRecord(
            id: e.uuid,
            type: e.typeString,
            value: e.value,
            unit: e.unitString,
            startTime: e.dateFrom,
            endTime: e.dateTo,
          ),
        )
        .toList();
  }

  DateTime _startOfToday() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }
}

/// Источник Google Fit / Health Connect для общего движка синка.
class GoogleFitSyncSource implements HealthSyncSource {
  const GoogleFitSyncSource({required GoogleFitService service})
      : _service = service;

  final GoogleFitService _service;

  @override
  String get source => 'google_fit';

  @override
  String get sourceName => 'Google Fit';

  @override
  int get subCategory => 7;

  /// Health Connect, в отличие от HealthKit, отдаёт реальный статус — можно
  /// спрашивать систему, а не полагаться на локальный флаг.
  @override
  Future<bool> hasPermission() => _service.hasCorePermissions();

  @override
  Future<List<ActivityHealthRecord>> fetchRecords({
    required DateTime start,
    required DateTime end,
  }) {
    return _service.fetchHealthData(startTime: start, endTime: end);
  }
}

class ImportGoogleFitService {
  ImportGoogleFitService({
    required GoogleFitService googleFitService,
    required GoogleFitPermissionStorage permissionStorage,
    required HealthBackendSyncService syncService,
  })  : _googleFitService = googleFitService,
        _permissionStorage = permissionStorage,
        _syncService = syncService;

  final GoogleFitService _googleFitService;
  final GoogleFitPermissionStorage _permissionStorage;
  final HealthBackendSyncService _syncService;

  Future<bool> requestPermission() async {
    final authorized = await _googleFitService.requestPermissions();
    await _permissionStorage.saveSyncEnabled(authorized);
    return authorized;
  }

  /// [force] обходит троттлинг: ручной тап по кнопке импорта должен сработать
  /// сразу, фоновый заход на экран — нет.
  Future<HealthSyncResult> import({bool force = true}) {
    return _syncService.sync(force: force);
  }
}
