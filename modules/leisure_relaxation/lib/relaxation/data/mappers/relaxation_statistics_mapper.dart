import 'package:leisure_relaxation/leisure_relaxation.dart';

extension RelaxationKindStatsMapper on RelaxationKindStatsDto {
  /// `null` для неизвестного вида отдыха — такую строку статистики просто
  /// пропускаем, вместо того чтобы врать пользователю подставленным типом.
  RelaxationKindStatsModel? toEntityOrNull() {
    final parsed = RelaxationKind.tryParse(kind);
    if (parsed == null) return null;

    return RelaxationKindStatsModel(
      kind: parsed,
      kindDisplay: kindDisplay ?? kind,
      totalSeconds: totalSeconds ?? 0,
      totalMinutes: totalMinutes ?? 0,
      percentage: percentage ?? 0,
    );
  }
}

extension RelaxationTrendPointMapper on RelaxationTrendPointDto {
  RelaxationTrendPointModel toEntity() {
    final seconds = <RelaxationKind, int>{};
    byKindSeconds?.forEach((key, value) {
      final parsed = RelaxationKind.tryParse(key);
      if (parsed != null) seconds[parsed] = value;
    });

    return RelaxationTrendPointModel(
      date: date,
      totalSeconds: totalSeconds ?? 0,
      totalMinutes: totalMinutes ?? 0,
      byKindSeconds: seconds,
    );
  }
}

extension RelaxationGoalProgressMapper on RelaxationGoalProgressDto {
  RelaxationGoalProgressModel? toEntityOrNull() {
    final parsed = RelaxationGoalKind.tryParse(kind);
    if (parsed == null) return null;

    return RelaxationGoalProgressModel(
      id: id,
      kind: parsed,
      targetMinutes: targetMinutes ?? 0,
      targetSeconds: targetSeconds ?? 0,
      actualSeconds: actualSeconds ?? 0,
      progressPercentage: progressPercentage ?? 0,
    );
  }
}

extension RelaxationPeriodStatsMapper on RelaxationPeriodStatsDto {
  RelaxationPeriodStatsModel toEntity() {
    return RelaxationPeriodStatsModel(
      period: RelaxationPeriod.tryParse(period) ?? RelaxationPeriod.day,
      startDate: startDate,
      endDate: endDate,
      sessionCount: sessionCount ?? 0,
      totalSeconds: totalSeconds ?? 0,
      totalMinutes: totalMinutes ?? 0,
      previousTotalSeconds: previousTotalSeconds ?? 0,
      changeSeconds: changeSeconds ?? 0,
      changePercentage: changePercentage,
      byKind: byKind?.map((dto) => dto.toEntityOrNull()).nonNulls.toList() ?? const [],
      trend: trend?.map((dto) => dto.toEntity()).toList() ?? const [],
      goals: goals?.map((dto) => dto.toEntityOrNull()).nonNulls.toList() ?? const [],
    );
  }
}

extension RelaxationDashboardMapper on RelaxationDashboardDto {
  RelaxationDashboardModel toEntity() {
    return RelaxationDashboardModel(
      date: date,
      today: today.toEntity(),
      week: week.toEntity(),
      month: month.toEntity(),
      recentSessions: recentSessions?.map((dto) => dto.toEntity()).toList() ?? const [],
    );
  }
}
