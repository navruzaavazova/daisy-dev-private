import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';

class AppleHealthService {
  final Health _health = Health();

  Future<bool> hasPermissions() async {
    final types = _importTypes;
    final permissions = types.map((e) => HealthDataAccess.READ).toList();
    return await _health.hasPermissions(types, permissions: permissions) == true;
  }

  Future<bool> requestPermissions() async {
    final types = _importTypes;
    final permissions = types.map((e) => HealthDataAccess.READ).toList();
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
      sourceName: 'Apple Health',
      records: records,
    );
  }

  Future<List<ActivityHealthRecord>> _fetchHealthData({
    required List<HealthDataType> types,
    DateTime? startTime,
    DateTime? endTime,
  }) async {
    final now = DateTime.now();
    final start = startTime ??
        now.subtract(
          const Duration(
            days: 1,
          ),
        );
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
        HealthDataType.SLEEP_IN_BED,
        HealthDataType.SLEEP_ASLEEP,
        HealthDataType.SLEEP_AWAKE,
        HealthDataType.SLEEP_DEEP,
        HealthDataType.SLEEP_LIGHT,
        HealthDataType.SLEEP_REM,
        HealthDataType.SLEEP_SESSION,
        HealthDataType.SLEEP_AWAKE_IN_BED,
        HealthDataType.SLEEP_UNKNOWN,
        HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
        HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
        HealthDataType.RESPIRATORY_RATE,
        HealthDataType.TOTAL_CALORIES_BURNED,
        HealthDataType.ACTIVE_ENERGY_BURNED,
        HealthDataType.WALKING_SPEED,
        HealthDataType.DISTANCE_WALKING_RUNNING,
        HealthDataType.APPLE_MOVE_TIME,
        HealthDataType.APPLE_STAND_TIME,
      ];

  List<HealthDataType> get _dashboardTypes => [
        HealthDataType.STEPS,
        HealthDataType.HEART_RATE,
        HealthDataType.WORKOUT,
        HealthDataType.SLEEP_IN_BED,
        HealthDataType.SLEEP_ASLEEP,
        HealthDataType.SLEEP_AWAKE,
        HealthDataType.SLEEP_DEEP,
        HealthDataType.SLEEP_LIGHT,
        HealthDataType.SLEEP_REM,
        HealthDataType.SLEEP_SESSION,
        HealthDataType.SLEEP_AWAKE_IN_BED,
        HealthDataType.SLEEP_UNKNOWN,
        HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
        HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
        HealthDataType.RESPIRATORY_RATE,
        HealthDataType.TOTAL_CALORIES_BURNED,
        HealthDataType.ACTIVE_ENERGY_BURNED,
        HealthDataType.WALKING_SPEED,
        HealthDataType.DISTANCE_WALKING_RUNNING,
        HealthDataType.APPLE_MOVE_TIME,
        HealthDataType.APPLE_STAND_TIME,
      ];
}

/// Источник Apple Health для общего движка синка.
class AppleHealthSyncSource implements HealthSyncSource {
  const AppleHealthSyncSource({
    required AppleHealthService service,
    required HealthPermissionStorage permissionStorage,
  })  : _service = service,
        _permissionStorage = permissionStorage;

  final AppleHealthService _service;
  final HealthPermissionStorage _permissionStorage;

  @override
  String get source => 'apple_health';

  @override
  String get sourceName => 'Apple Health';

  @override
  int get subCategory => 8;

  /// iOS не отдаёт реальный read-статус: `hasPermissions` для чтения всегда
  /// возвращает null/false. Ориентируемся на флаг, выставленный в явном
  /// connect-флоу, — так же, как это делает [HealthDashboardService].
  @override
  Future<bool> hasPermission() async => _permissionStorage.getSyncEnabled();

  @override
  Future<List<ActivityHealthRecord>> fetchRecords({
    required DateTime start,
    required DateTime end,
  }) {
    return _service.fetchHealthData(startTime: start, endTime: end);
  }
}

class ImportAppleHealthService {
  ImportAppleHealthService({
    required AppleHealthService appleHealthService,
    required HealthPermissionStorage permissionStorage,
    required HealthBackendSyncService syncService,
  })  : _appleHealthService = appleHealthService,
        _permissionStorage = permissionStorage,
        _syncService = syncService;

  final AppleHealthService _appleHealthService;
  final HealthPermissionStorage _permissionStorage;
  final HealthBackendSyncService _syncService;

  Future<bool> requestPermission() async {
    final authorized = await _appleHealthService.requestPermissions();
    await _permissionStorage.saveSyncEnabled(authorized);
    return authorized;
  }

  /// [force] обходит троттлинг: ручной тап по кнопке импорта должен сработать
  /// сразу, фоновый заход на экран — нет.
  Future<HealthSyncResult> import({bool force = true}) {
    return _syncService.sync(force: force);
  }
}
