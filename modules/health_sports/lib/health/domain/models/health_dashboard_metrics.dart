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
    this.activities = const [],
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
  final List<NativeActivityGroup> activities;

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
    var sleepTime = Duration.zero;
    var totalWorkoutTime = Duration.zero;

    final stepsRecords = <NativeActivityRecordItem>[];
    final heartRecords = <NativeActivityRecordItem>[];
    final calorieRecords = <NativeActivityRecordItem>[];
    final distanceRecords = <NativeActivityRecordItem>[];
    final sleepRecords = <NativeActivityRecordItem>[];
    final workoutRecords = <NativeActivityRecordItem>[];

    for (final record in records) {
      final type = record.type.toUpperCase();
      final value = _numericValue(record.value);

      switch (type) {
        case 'HEART_RATE':
          latestHeartRate = _latest(latestHeartRate, record);
          if (value != null) {
            heartRecords.add(NativeActivityRecordItem(
              valueText: _formatNum(value),
              unit: 'bpm',
            ));
          }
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
          if (value != null) {
            distanceRecords.add(NativeActivityRecordItem(
              valueText: _formatNum(value),
              unit: 'm',
            ));
          }
        case 'STEPS':
          steps += value ?? 0;
          if (value != null) {
            stepsRecords.add(NativeActivityRecordItem(
              valueText: _formatNum(value),
              unit: 'steps',
            ));
          }
        case 'TOTAL_CALORIES_BURNED':
          totalCalories += value ?? 0;
          if (value != null) {
            calorieRecords.add(NativeActivityRecordItem(
              valueText: _formatNum(value),
              unit: 'kcal',
            ));
          }
        case 'ACTIVE_ENERGY_BURNED':
          activeCalories += value ?? 0;
          if (value != null) {
            calorieRecords.add(NativeActivityRecordItem(
              valueText: _formatNum(value),
              unit: 'kcal',
            ));
          }
        case 'APPLE_MOVE_TIME':
        case 'APPLE_STAND_TIME':
          workoutTime += _durationFromValueOrRange(record, value);
        case 'WORKOUT':
          final workoutDuration = record.endTime.difference(record.startTime);
          totalWorkoutTime += workoutDuration;
          workoutRecords.add(NativeActivityRecordItem(
            valueText: _formatDuration(workoutDuration),
            unit: '',
          ));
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
            final sleepDuration = record.endTime.difference(record.startTime);
            relaxTime += sleepDuration;
            sleepTime += sleepDuration;
            sleepRecords.add(NativeActivityRecordItem(
              valueText: _formatDuration(sleepDuration),
              unit: '',
            ));
          }
      }
    }

    final heartRate = _numericValue(latestHeartRate?.value);
    final systolic = _numericValue(latestSystolic?.value);
    final diastolic = _numericValue(latestDiastolic?.value);
    final distanceMiles = _metersToMiles(distanceMeters);
    final kcalBurned = totalCalories > 0
        ? totalCalories
        : activeCalories > 0
            ? activeCalories
            : workoutCalories;

    final activities = <NativeActivityGroup>[];
    if (steps > 0) {
      activities.add(NativeActivityGroup(
        key: 'steps',
        title: 'Steps',
        valueText: _formatNum(steps),
        unit: 'steps',
        records: stepsRecords,
      ));
    }
    if (heartRate != null && heartRate > 0) {
      activities.add(NativeActivityGroup(
        key: 'heart_rate',
        title: 'Heart Rate',
        valueText: _formatNum(heartRate),
        unit: 'bpm',
        records: heartRecords,
      ));
    }
    if (kcalBurned > 0) {
      activities.add(NativeActivityGroup(
        key: 'calories',
        title: 'Calories',
        valueText: _formatNum(kcalBurned),
        unit: 'kcal',
        records: calorieRecords,
      ));
    }
    if (distanceMeters > 0) {
      activities.add(NativeActivityGroup(
        key: 'distance',
        title: 'Distance',
        valueText: distanceMiles.toStringAsFixed(2),
        unit: 'mi',
        records: distanceRecords,
      ));
    }
    if (sleepTime > Duration.zero) {
      activities.add(NativeActivityGroup(
        key: 'sleep',
        title: 'Sleep',
        valueText: _formatDuration(sleepTime),
        unit: '',
        records: sleepRecords,
      ));
    }
    if (totalWorkoutTime > Duration.zero) {
      activities.add(NativeActivityGroup(
        key: 'workout',
        title: 'Workout',
        valueText: _formatDuration(totalWorkoutTime),
        unit: '',
        records: workoutRecords,
      ));
    }
    if (systolic != null && diastolic != null) {
      activities.add(NativeActivityGroup(
        key: 'blood_pressure',
        title: 'Blood Pressure',
        valueText: '${_formatNum(systolic)}/${_formatNum(diastolic)}',
        unit: '',
        records: [
          NativeActivityRecordItem(
            valueText: '${_formatNum(systolic)}/${_formatNum(diastolic)}',
            unit: 'mmHg',
          ),
        ],
      ));
    }

    return HealthDashboardMetrics(
      sourceName: sourceName,
      heartRate: heartRate,
      bloodPressureSystolic: systolic,
      bloodPressureDiastolic: diastolic,
      bm: heartRate,
      tempo: _numericValue(latestTempo?.value),
      distance: distanceMiles,
      steps: steps,
      kcalBurned: kcalBurned,
      walkingTime: walkingTime,
      runTime: runTime,
      relaxTime: relaxTime,
      workoutTime: workoutTime,
      activities: activities,
    );
  }

  static String _formatNum(double value) {
    if (value % 1 == 0) return value.toStringAsFixed(0);
    return value.toStringAsFixed(1);
  }

  static String _formatDuration(Duration duration) {
    if (duration <= Duration.zero) return '0m';
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (hours > 0 && minutes > 0) return '${hours}h ${minutes}m';
    if (hours > 0) return '${hours}h';
    return '${minutes}m';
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
