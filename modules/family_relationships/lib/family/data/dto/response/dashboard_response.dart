import 'package:family_relationships/family/domain/models/dashboard_data.dart';

/// Response for `GET /relationships/dashboard/`.
///
/// Hand-parsed (no codegen). Parses the `data.activity` and
/// `data.relationships` arrays straight into domain models.
class DashboardResponse {
  const DashboardResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory DashboardResponse.fromJson(Map<String, dynamic> json) {
    final root = json['data'];
    final map = root is Map<String, dynamic> ? root : const <String, dynamic>{};
    final rawActivity = map['activity'];
    final rawRelationships = map['relationships'];

    return DashboardResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String?,
      data: DashboardData(
        activity: rawActivity is List
            ? rawActivity
                .whereType<Map<String, dynamic>>()
                .map(_activityFromJson)
                .toList()
            : const [],
        relationships: rawRelationships is List
            ? rawRelationships
                .whereType<Map<String, dynamic>>()
                .map(_relationshipFromJson)
                .toList()
            : const [],
      ),
    );
  }

  final bool success;
  final String? message;
  final DashboardData data;
}

ActivityDay _activityFromJson(Map<String, dynamic> json) => ActivityDay(
      date: DateTime.tryParse(json['date'] as String? ?? ''),
      dateCompact: (json['date_compact'] as num?)?.toInt() ?? 0,
      weekday: json['weekday'] as String? ?? '',
      weekdayCompact: json['weekday_compact'] as String? ?? '',
      target: (json['target'] as num?)?.toDouble() ?? 0,
      actual: (json['actual'] as num?)?.toDouble() ?? 0,
      interactionScore: (json['interaction_score'] as num?)?.toDouble() ?? 0,
      interactionScoreCompact:
          (json['interaction_score_compact'] as num?)?.toDouble() ?? 0,
    );

DashboardRelationship _relationshipFromJson(Map<String, dynamic> json) =>
    DashboardRelationship(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      interactionScore: (json['interaction_score'] as num?)?.toDouble() ?? 0,
    );
