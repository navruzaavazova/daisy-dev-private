import 'package:health/health.dart';

class HealthServer {
  final Health _health = Health();

  Future<bool> checkAndRequestPermissions() async {
    final types = _commonTypes;
    final permissions = types.map((e) => HealthDataAccess.READ_WRITE).toList();

    bool granted =
        await _health.requestAuthorization(types, permissions: permissions);
    return granted;
  }

  Future<List<HealthDataPoint>> fetchData() async {
    final now = DateTime.now();
    final start = now.subtract(
      const Duration(
        days: 30,
      ),
    );
    final types = _commonTypes;

    final data = await _health.getHealthDataFromTypes(
      startTime: start,
      endTime: now,
      types: types,
    );
    return _health.removeDuplicates(data);
  }

  Future<void> createSampleData() async {
    final now = DateTime.now();
    final earlier = now.subtract(const Duration(hours: 1));

    // Example steps data
    await _health.writeHealthData(
      value: 1200,
      type: HealthDataType.STEPS,
      startTime: earlier,
      endTime: now,
    );

    // Example workout data
    //  Example sleep data (Sleep)
    // await _health.writeHealthData(
    //   1, // 1 — сон (Apple Health хранит как состояние)
    //   HealthDataType.SLEEP_ASLEEP,
    //   earlier,
    //   now,
    // );
  }

  /// Часто используемые типы данных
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
