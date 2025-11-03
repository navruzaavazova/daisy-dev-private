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
        days: 30,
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

  /// Запись тестовых данных
  Future<void> writeSampleData() async {
    final now = DateTime.now();
    final earlier = now.subtract(const Duration(hours: 1));

    await _health.writeHealthData(
      value: 1200,
      type: HealthDataType.STEPS,
      startTime: earlier,
      endTime: now,
    );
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
