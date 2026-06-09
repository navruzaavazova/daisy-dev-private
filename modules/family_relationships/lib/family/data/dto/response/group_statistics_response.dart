/// Response for `GET /relationships/groups/{id}/statistics/`.
///
/// Hand-parsed (no codegen). Group-level aggregates the backend computes for
/// us, so the Category Detail header doesn't have to (incorrectly) reconstruct
/// them from a paginated member list.
class GroupStatisticsResponse {
  const GroupStatisticsResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory GroupStatisticsResponse.fromJson(Map<String, dynamic> json) {
    final raw = json['data'];
    return GroupStatisticsResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String?,
      data: raw is Map<String, dynamic>
          ? GroupStatisticsDto.fromJson(raw)
          : null,
    );
  }

  final bool success;
  final String? message;
  final GroupStatisticsDto? data;
}

class GroupStatisticsDto {
  const GroupStatisticsDto({
    required this.memberCount,
    required this.interactionScore,
    required this.weeklyTargetInteractions,
    required this.actualWeeklyInteractions,
    required this.lastContactedAt,
  });

  factory GroupStatisticsDto.fromJson(Map<String, dynamic> json) {
    final rawLast = json['last_contacted_at'] as String?;
    return GroupStatisticsDto(
      memberCount: json['member_count'] as int? ?? 0,
      interactionScore: (json['interaction_score'] as num?) ?? 0,
      weeklyTargetInteractions:
          json['weekly_target_interactions'] as int? ?? 0,
      actualWeeklyInteractions:
          json['actual_weekly_interactions'] as int? ?? 0,
      lastContactedAt:
          rawLast == null ? null : DateTime.tryParse(rawLast),
    );
  }

  final int memberCount;
  final num interactionScore;
  final int weeklyTargetInteractions;
  final int actualWeeklyInteractions;
  final DateTime? lastContactedAt;
}
