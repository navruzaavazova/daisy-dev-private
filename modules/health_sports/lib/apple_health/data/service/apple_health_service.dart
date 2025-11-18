import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';

class AppleHealthService {
  final Health _health = Health();

  /// Проверка разрешений
  Future<bool> requestPermissions() async {
    final types = _commonTypes;
    final permissions = types.map((e) => HealthDataAccess.READ_WRITE).toList();
    return _health.requestAuthorization(types, permissions: permissions);
  }

  /// Получение health-данных (за последние 30 дней)
  Future<List<ActivityHealthRecord>> fetchHealthData() async {
    final now = DateTime.now();
    final start = now.subtract(
      const Duration(
        days: 1,
      ),
    );
    final data = await _health.getHealthDataFromTypes(
      startTime: start,
      endTime: now,
      types: _commonTypes,
    );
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

  List<HealthDataType> get _commonTypes => [
        HealthDataType.STEPS,
        HealthDataType.HEART_RATE,
        HealthDataType.WORKOUT,
        HealthDataType.SLEEP_ASLEEP,
        HealthDataType.SLEEP_IN_BED,
        HealthDataType.SLEEP_AWAKE,
        HealthDataType.ACTIVE_ENERGY_BURNED,
        HealthDataType.APPLE_STAND_TIME,
        HealthDataType.DISTANCE_WALKING_RUNNING,
      ];
}

class ImportAppleHealthService {
  final AppleHealthService _appleHealthService;
  final CreateActivityUseCase _createActivityUseCase;
  final CreateHealthRecordUseCase _createHealthRecordUseCase;
  final GetActivitiesUseCase _getActivitiesUseCase;
  final HealthPermissionStorage _permissionStorage;

  ImportAppleHealthService(
      {required AppleHealthService appleHealthService,
      required CreateActivityUseCase createActivityUseCase,
      required CreateHealthRecordUseCase createHealthRecordUseCase,
      required GetActivitiesUseCase getActivitiesUseCase,
      required HealthPermissionStorage permissionStorage})
      : _appleHealthService = appleHealthService,
        _createActivityUseCase = createActivityUseCase,
        _createHealthRecordUseCase = createHealthRecordUseCase,
        _getActivitiesUseCase = getActivitiesUseCase,
        _permissionStorage = permissionStorage;

  Future<bool> requestPermission() async {
    final authorized = await _appleHealthService.requestPermissions();
    await _permissionStorage.saveSyncEnabled(authorized);
    return authorized;
  }

  Future<void> import() async {
    // 0. Проверяем сохранённый статус разрешения
    final savedPermission = await _permissionStorage.getSyncEnabled();

    bool authorized;

    if (savedPermission == null) {
      // Первый запуск → спросим разрешение
      authorized = await requestPermission();
      await _permissionStorage.saveSyncEnabled(authorized);
    } else if (savedPermission == false) {
      // Ранее отказано → снова спросим
      authorized = await _appleHealthService.requestPermissions();
      await _permissionStorage.saveSyncEnabled(authorized);
    } else {
      // Ранее разрешено → используем сохранённый статус
      authorized = true;
    }

    if (!authorized) {
      print("❌ Пользователь не дал доступ к Apple Health. Импорт отменён.");
      return;
    }

    // 1. Проверяем сегодняшние активности categoryId = 2
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);

    final existingResult = await _getActivitiesUseCase(
      ActivitiesQueryModel(
        category: 2,
        startDateFrom: startOfDay,
        endToDate: now,
      ),
    );

    final alreadyImported = existingResult.fold(
      onFailure: (_) {},
      onSuccess: (s) => s.results,
    );

    // 3. Идём за данными в Apple Health
    final healthData = await _appleHealthService.fetchHealthData();

    print("📥 Найдено Health записей: ${healthData.length}");

    for (final item in healthData) {
      final value = toDoubleSafe(item.value);
      if (value == null) {
        print("⏭ Пропуск записи: item.value не число → ${item.value}");
        continue;
      }

      // 4. Создаём Activity
      final activityResult = await _createActivityUseCase(
        ActivityUseCaseParams(
          customActivityId: item.id,
          title: _normalizeTitle(item.type),
          startTime: item.startTime,
          endTime: item.endTime,
          subCategory: 2,
          status: "completed",
        ),
      );

      await activityResult.fold(
        onFailure: (f) async {
          print("❌ Ошибка создания Activity: $f");
        },
        onSuccess: (activity) async {
          // 5. Создаём HealthRecord, привязывая к Activity
          await _createHealthRecordUseCase(
            CreateHealthRecordUseCaseParams(
              user: activity.user,
              activity: activity.id,
              source: "apple_health",
              value: value,
              unit: item.unit,
            ),
          );
        },
      );
    }

    print("✅ Импорт Apple Health завершён.");
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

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
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value.trim());
    return null;
  }
}
