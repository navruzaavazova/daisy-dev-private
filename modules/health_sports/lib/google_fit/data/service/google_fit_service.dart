import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';

/// Доменный статус Health Connect — чтобы presentation не тянул типы плагина.
enum HealthConnectAvailability {
  available,

  /// Провайдера нет: до Android 14 это отдельное приложение из Play, а на части
  /// прошивок (MIUI/HyperOS) его нет вовсе.
  notInstalled,

  /// Провайдер есть, но версия старая — нужен апдейт из Play.
  updateRequired,
}

class GoogleFitService {
  final Health _health = Health();

  bool _configured = false;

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

  Future<bool> isAvailable() async {
    await _ensureConfigured();
    return _health.isHealthConnectAvailable();
  }

  /// Открывает Play Store на странице Health Connect — и для установки, и для
  /// обновления устаревшего провайдера.
  Future<void> installHealthConnect() => _health.installHealthConnect();

  Future<bool> hasPermissions() async {
    if (!await isAvailable()) return false;
    final types = _importTypes;
    final permissions = types.map((e) => HealthDataAccess.READ).toList();
    return await _health.hasPermissions(types, permissions: permissions) == true;
  }

  /// Проверка «подключён ли Google Fit» по ключевому типу (STEPS), который
  /// всегда входит в запрос разрешений. Полный список _importTypes для этого не
  /// годится: один невыданный необязательный тип (например, добавленный позже)
  /// заставит hasPermissions вернуть false, хотя аккаунт реально подключён.
  Future<bool> hasCorePermissions() async {
    if (!await isAvailable()) return false;
    const core = [HealthDataType.STEPS];
    final permissions = core.map((e) => HealthDataAccess.READ).toList();
    return await _health.hasPermissions(core, permissions: permissions) == true;
  }

  Future<bool> requestPermissions() async {
    if (!await isAvailable()) return false;
    final types = _importTypes;
    final permissions = types.map((e) => HealthDataAccess.READ).toList();

    // Google Fit тоже через этот метод работает
    return _health.requestAuthorization(types, permissions: permissions);
  }

  /// Без границ отдаёт последние сутки. Синк с бэкендом передаёт своё окно —
  /// от прошлой успешной отправки, чтобы не перечитывать уже залитое.
  Future<List<ActivityHealthRecord>> fetchHealthData({
    DateTime? startTime,
    DateTime? endTime,
  }) {
    return _fetchHealthData(
      types: _importTypes,
      startTime: startTime,
      endTime: endTime,
    );
  }

  Future<HealthDashboardMetrics> fetchDashboardMetrics() async {
    final records = await _fetchHealthData(
      types: _dashboardTypes,
      startTime: _startOfToday(),
    );

    return HealthDashboardMetrics.fromRecords(
      sourceName: 'Google Fit',
      records: records,
    );
  }

  Future<List<ActivityHealthRecord>> _fetchHealthData({
    required List<HealthDataType> types,
    DateTime? startTime,
    DateTime? endTime,
  }) async {
    if (!await isAvailable()) return const [];

    final now = DateTime.now();
    final start = startTime ?? now.subtract(const Duration(days: 1));

    final data = <HealthDataPoint>[];
    for (final type in types) {
      try {
        final items = await _health.getHealthDataFromTypes(
          startTime: start,
          endTime: endTime ?? now,
          types: [type],
        );
        data.addAll(items);
      } catch (_) {
        continue;
      }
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

  List<HealthDataType> get _importTypes => [
        HealthDataType.STEPS,
        HealthDataType.HEART_RATE,
        HealthDataType.WORKOUT,
        HealthDataType.SLEEP_ASLEEP,
        HealthDataType.SLEEP_AWAKE,
        HealthDataType.SLEEP_DEEP,
        HealthDataType.SLEEP_LIGHT,
        HealthDataType.SLEEP_REM,
        HealthDataType.SLEEP_SESSION,
        HealthDataType.SLEEP_AWAKE_IN_BED,
        HealthDataType.SLEEP_OUT_OF_BED,
        HealthDataType.SLEEP_UNKNOWN,
        HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
        HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
        HealthDataType.RESPIRATORY_RATE,
        HealthDataType.TOTAL_CALORIES_BURNED,
        HealthDataType.ACTIVE_ENERGY_BURNED,
        HealthDataType.SPEED,
        HealthDataType.DISTANCE_DELTA,
      ];

  List<HealthDataType> get _dashboardTypes => [
        HealthDataType.STEPS,
        HealthDataType.HEART_RATE,
        HealthDataType.WORKOUT,
        HealthDataType.SLEEP_ASLEEP,
        HealthDataType.SLEEP_AWAKE,
        HealthDataType.SLEEP_DEEP,
        HealthDataType.SLEEP_LIGHT,
        HealthDataType.SLEEP_REM,
        HealthDataType.SLEEP_SESSION,
        HealthDataType.SLEEP_AWAKE_IN_BED,
        HealthDataType.SLEEP_OUT_OF_BED,
        HealthDataType.SLEEP_UNKNOWN,
        HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
        HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
        HealthDataType.RESPIRATORY_RATE,
        HealthDataType.TOTAL_CALORIES_BURNED,
        HealthDataType.ACTIVE_ENERGY_BURNED,
        HealthDataType.SPEED,
        HealthDataType.DISTANCE_DELTA,
      ];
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
