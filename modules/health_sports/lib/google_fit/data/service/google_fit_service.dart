import 'package:actions/actions.dart';
import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';

class GoogleFitService {
  final Health _health = Health();

  Future<bool> hasPermissions() async {
    final types = _importTypes;
    final permissions = types.map((e) => HealthDataAccess.READ).toList();
    return await _health.hasPermissions(types, permissions: permissions) == true;
  }

  /// Проверка «подключён ли Google Fit» по ключевому типу (STEPS), который
  /// всегда входит в запрос разрешений. Полный список _importTypes для этого не
  /// годится: один невыданный необязательный тип (например, добавленный позже)
  /// заставит hasPermissions вернуть false, хотя аккаунт реально подключён.
  Future<bool> hasCorePermissions() async {
    const core = [HealthDataType.STEPS];
    final permissions = core.map((e) => HealthDataAccess.READ).toList();
    return await _health.hasPermissions(core, permissions: permissions) == true;
  }

  Future<bool> requestPermissions() async {
    final types = _importTypes;
    final permissions = types.map((e) => HealthDataAccess.READ).toList();

    // Google Fit тоже через этот метод работает
    return _health.requestAuthorization(types, permissions: permissions);
  }

  Future<List<ActivityHealthRecord>> fetchHealthData() async {
    return _fetchHealthData(types: _importTypes);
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
        for (final item in items) {
          print("TYPE: ${item.type}");
          print("VALUE TYPE: ${item.value.runtimeType}");
          print("VALUE: ${item.value}");
        }

        data.addAll(items);
      } catch (_) {
        print("⚠️ Failed to fetch $type: $_");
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

class ImportGoogleFitService {
  final GoogleFitService _googleFitService;
  final CreateActivityUseCase _createActivityUseCase;
  final CreateHealthRecordUseCase _createHealthRecordUseCase;
  final GetActivitiesUseCase _getActivitiesUseCase;
  final GoogleFitPermissionStorage _permissionStorage;

  ImportGoogleFitService({
    required GoogleFitService googleFitService,
    required CreateActivityUseCase createActivityUseCase,
    required CreateHealthRecordUseCase createHealthRecordUseCase,
    required GetActivitiesUseCase getActivitiesUseCase,
    required GoogleFitPermissionStorage permissionStorage,
  })  : _googleFitService = googleFitService,
        _createActivityUseCase = createActivityUseCase,
        _createHealthRecordUseCase = createHealthRecordUseCase,
        _getActivitiesUseCase = getActivitiesUseCase,
        _permissionStorage = permissionStorage;

  Future<bool> requestPermission() async {
    final authorized = await _googleFitService.requestPermissions();
    await _permissionStorage.saveSyncEnabled(authorized);
    return authorized;
  }

  Future<void> import() async {
    final savedPermission = _permissionStorage.getSyncEnabled();
    bool authorized;

    if (savedPermission == false) {
      authorized = await _googleFitService.requestPermissions();
      await _permissionStorage.saveSyncEnabled(authorized);
    } else {
      authorized = true;
    }

    if (!authorized) {
      print("❌ Нет разрешения Google Fit — импорт отменён.");
      return;
    }

    // ---------- 1. Получаем уже импортированные ----------
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);

    final existingResult = await _getActivitiesUseCase(
      ActivitiesQueryModel(
        category: 2,
        startDateFrom: startOfDay,
        endToDate: now,
      ),
    );

    final importedIds = existingResult.fold<Set<String>>(
      onFailure: (_) => <String>{},
      onSuccess: (s) =>
          s.results.map((e) => e.customActivityId).whereType<String>().toSet(),
    );

    // ---------- 2. Данные Google Fit ----------
    final healthData = await _googleFitService.fetchHealthData();

    print("📥 Google Fit записей: ${healthData.length}");

    // ---------- 3. Фильтр ----------
    final newItems = healthData.where((item) {
      final exists = importedIds.contains(item.id);
      if (exists) {
        print("⏭ Уже импортирован: ${item.id}");
      }
      return !exists;
    }).toList();

    print("✨ Новых записей: ${newItems.length}");

    // ---------- 4. Импорт ----------
    for (final item in newItems) {
      final value = toDoubleSafe(item.value);
      if (value == null) continue;

      final activityResult = await _createActivityUseCase(
        ActivityUseCaseParams(
          customActivityId: item.id,
          title: _normalizeTitle(item.type),
          startTime: item.startTime,
          endTime: item.endTime,
          subCategory: 7,
          source: 'google_fit',
          status: "completed",
        ),
      );

      await activityResult.fold(
        onFailure: (_) async {
          print("❌ Ошибка создания Activity");
        },
        onSuccess: (activity) async {
          final userId = activity.user;
          if (userId == null) return;
          await _createHealthRecordUseCase(
            CreateHealthRecordUseCaseParams(
              user: userId,
              activity: activity.id,
              source: "google_fit",
              value: value,
              unit: normalizeUnit(item.unit),
            ),
          );
        },
      );
    }

    print("✅ Google Fit импорт завершён");
  }

  // Helpers
  String _normalizeTitle(String raw) {
    switch (raw) {
      case "HEART_RATE":
        return "Heart Rate";
      case "STEPS":
        return "Steps";
      default:
        return raw.replaceAll("_", " ").toLowerCase();
    }
  }

  double? toDoubleSafe(dynamic value) {
    if (value == null) return null;

    if (value is NumericHealthValue) {
      return value.numericValue.toDouble();
    }

    if (value is num) {
      return value.toDouble();
    }

    return null;
  }

  String normalizeUnit(String? raw) {
    if (raw == null) return "";
    final normalized = raw.toLowerCase().trim();

    if (normalized.contains('beat')) return 'bpm';
    if (normalized.contains('calorie')) return 'kcal';
    if (normalized.contains('meter')) return 'm';
    if (normalized.contains('minute')) return 'min';
    if (normalized.contains('hour')) return 'h';
    if (normalized.contains('count')) return 'count';
    if (normalized.contains('step')) return 'steps';

    return normalized;
  }
}
