import 'dart:io';

import 'package:flutter/services.dart';

/// Today's Apple Activity rings, paired with the goals the user set for them.
///
/// Apple exposes exactly three goals — Move, Exercise, Stand — and no step goal
/// at all. Steps therefore stay a bare fact in the summary; only these can be
/// phrased as progress.
class ActivityRings {
  const ActivityRings({
    required this.moveKcal,
    required this.moveGoalKcal,
    required this.exerciseMinutes,
    required this.exerciseGoalMinutes,
    required this.standHours,
    required this.standGoalHours,
  });

  final double moveKcal;
  final double moveGoalKcal;
  final double exerciseMinutes;
  final double exerciseGoalMinutes;
  final double standHours;
  final double standGoalHours;

  /// A user who has never opened Fitness has rings, but all goals are zero.
  /// Without a goal there is nothing to compare against, so we keep the plain
  /// backend metrics instead.
  bool get hasAnyGoal =>
      moveGoalKcal > 0 || exerciseGoalMinutes > 0 || standGoalHours > 0;

  static ActivityRings? fromJson(Map<String, dynamic> json) {
    double? read(String key) => (json[key] as num?)?.toDouble();

    final moveKcal = read('moveKcal');
    final moveGoalKcal = read('moveGoalKcal');
    final exerciseMinutes = read('exerciseMinutes');
    final exerciseGoalMinutes = read('exerciseGoalMinutes');
    final standHours = read('standHours');
    final standGoalHours = read('standGoalHours');

    if (moveKcal == null ||
        moveGoalKcal == null ||
        exerciseMinutes == null ||
        exerciseGoalMinutes == null ||
        standHours == null ||
        standGoalHours == null) {
      return null;
    }

    return ActivityRings(
      moveKcal: moveKcal,
      moveGoalKcal: moveGoalKcal,
      exerciseMinutes: exerciseMinutes,
      exerciseGoalMinutes: exerciseGoalMinutes,
      standHours: standHours,
      standGoalHours: standGoalHours,
    );
  }
}

/// Reads the rings. An interface so the summary can be tested without a
/// platform channel, and so Android — which has no equivalent in Health
/// Connect — can stay on the null-returning path forever.
abstract interface class ActivityRingsService {
  /// Null whenever the rings are unavailable: not iOS, HealthKit denied,
  /// nothing recorded yet today, or the channel is missing. Never throws.
  Future<ActivityRings?> today();
}

class AppleActivityRingsService implements ActivityRingsService {
  const AppleActivityRingsService();

  static const _channel = MethodChannel('ai.daisy/activity_rings');

  @override
  Future<ActivityRings?> today() async {
    if (!Platform.isIOS) return null;

    try {
      final json = await _channel.invokeMapMethod<String, dynamic>(
        'todaysRings',
      );
      return json == null ? null : ActivityRings.fromJson(json);
    } catch (_) {
      // The rings are an enhancement, never a dependency. A missing plugin, a
      // denied permission, or a HealthKit fault must not degrade the summary —
      // it just falls back to un-compared metrics.
      return null;
    }
  }
}
