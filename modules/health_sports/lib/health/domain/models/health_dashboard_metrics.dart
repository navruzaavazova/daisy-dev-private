import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';

class HealthDashboardMetrics {
  const HealthDashboardMetrics({
    required this.sourceName,
    this.heartRate,
    this.bloodPressureSystolic,
    this.bloodPressureDiastolic,
    this.bm,
    this.tempo,
    this.distance = 0,
    this.steps = 0,
    this.kcalBurned = 0,
    this.walkingTime = Duration.zero,
    this.runTime = Duration.zero,
    this.relaxTime = Duration.zero,
    this.workoutTime = Duration.zero,
  });

  final String sourceName;
  final double? heartRate;
  final double? bloodPressureSystolic;
  final double? bloodPressureDiastolic;
  final double? bm;
  final double? tempo;
  final double distance;
  final double steps;
  final double kcalBurned;
  final Duration walkingTime;
  final Duration runTime;
  final Duration relaxTime;
  final Duration workoutTime;

  bool get hasData {
    return heartRate != null ||
        bloodPressureSystolic != null ||
        bloodPressureDiastolic != null ||
        bm != null ||
        tempo != null ||
        distance > 0 ||
        steps > 0 ||
        kcalBurned > 0 ||
        walkingTime > Duration.zero ||
        runTime > Duration.zero ||
        relaxTime > Duration.zero ||
        workoutTime > Duration.zero;
  }

  factory HealthDashboardMetrics.empty({required String sourceName}) {
    return HealthDashboardMetrics(sourceName: sourceName);
  }

  factory HealthDashboardMetrics.fromRecords({
    required String sourceName,
    required List<ActivityHealthRecord> records,
  }) {
    ActivityHealthRecord? latestHeartRate;
    ActivityHealthRecord? latestSystolic;
    ActivityHealthRecord? latestDiastolic;
    ActivityHealthRecord? latestTempo;
    var distanceMeters = 0.0;
    var steps = 0.0;
    var totalCalories = 0.0;
    var activeCalories = 0.0;
    var workoutCalories = 0.0;
    var walkingTime = Duration.zero;
    var runTime = Duration.zero;
    var relaxTime = Duration.zero;
    var workoutTime = Duration.zero;

    for (final record in records) {
      final type = record.type.toUpperCase();
      final value = _numericValue(record.value);

      switch (type) {
        case 'HEART_RATE':
          latestHeartRate = _latest(latestHeartRate, record);
        case 'BLOOD_PRESSURE_SYSTOLIC':
          latestSystolic = _latest(latestSystolic, record);
        case 'BLOOD_PRESSURE_DIASTOLIC':
          latestDiastolic = _latest(latestDiastolic, record);
        case 'WALKING_SPEED':
        case 'SPEED':
          latestTempo = _latest(latestTempo, record);
        case 'DISTANCE_WALKING_RUNNING':
        case 'DISTANCE_DELTA':
          distanceMeters += value ?? 0;
        case 'STEPS':
          steps += value ?? 0;
        case 'TOTAL_CALORIES_BURNED':
          totalCalories += value ?? 0;
        case 'ACTIVE_ENERGY_BURNED':
          activeCalories += value ?? 0;
        case 'APPLE_MOVE_TIME':
        case 'APPLE_STAND_TIME':
          workoutTime += _durationFromValueOrRange(record, value);
        case 'WORKOUT':
          final workoutDuration = record.endTime.difference(record.startTime);
          final workoutValue = record.value;
          if (workoutValue is WorkoutHealthValue) {
            workoutCalories += (workoutValue.totalEnergyBurned ?? 0).toDouble();
            switch (workoutValue.workoutActivityType) {
              case HealthWorkoutActivityType.RUNNING:
              case HealthWorkoutActivityType.RUNNING_TREADMILL:
                runTime += workoutDuration;
              case HealthWorkoutActivityType.WALKING:
              case HealthWorkoutActivityType.WALKING_TREADMILL:
                walkingTime += workoutDuration;
              case HealthWorkoutActivityType.YOGA:
              case HealthWorkoutActivityType.MIND_AND_BODY:
              case HealthWorkoutActivityType.TAI_CHI:
                relaxTime += workoutDuration;
              default:
                workoutTime += workoutDuration;
            }
          } else {
            workoutTime += workoutDuration;
          }
        default:
          if (type.startsWith('SLEEP_')) {
            relaxTime += record.endTime.difference(record.startTime);
          }
      }
    }

    return HealthDashboardMetrics(
      sourceName: sourceName,
      heartRate: _numericValue(latestHeartRate?.value),
      bloodPressureSystolic: _numericValue(latestSystolic?.value),
      bloodPressureDiastolic: _numericValue(latestDiastolic?.value),
      bm: _numericValue(latestHeartRate?.value),
      tempo: _numericValue(latestTempo?.value),
      distance: _metersToMiles(distanceMeters),
      steps: steps,
      kcalBurned: totalCalories > 0
          ? totalCalories
          : activeCalories > 0
              ? activeCalories
              : workoutCalories,
      walkingTime: walkingTime,
      runTime: runTime,
      relaxTime: relaxTime,
      workoutTime: workoutTime,
    );
  }

  static ActivityHealthRecord _latest(
    ActivityHealthRecord? current,
    ActivityHealthRecord candidate,
  ) {
    if (current == null || candidate.endTime.isAfter(current.endTime)) {
      return candidate;
    }
    return current;
  }

  static Duration _durationFromValueOrRange(
    ActivityHealthRecord record,
    double? value,
  ) {
    if (value != null && value > 0) {
      return Duration(seconds: value.round());
    }
    return record.endTime.difference(record.startTime);
  }

  static double? _numericValue(HealthValue? value) {
    if (value == null) return null;
    if (value is NumericHealthValue) {
      return value.numericValue.toDouble();
    }

    final match = RegExp(r'[-+]?[0-9]*\.?[0-9]+').firstMatch(
      value.toString(),
    );
    if (match == null) return null;
    return double.tryParse(match.group(0)!);
  }

  static double _metersToMiles(double meters) {
    return meters / 1609.344;
  }
}
