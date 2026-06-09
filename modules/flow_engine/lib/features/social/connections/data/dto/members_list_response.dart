import 'package:flow_engine/features/social/connections/domain/models/connection_model.dart';
import 'package:flow_engine/features/social/connections/domain/models/connections_list_model.dart';

/// Response for `GET /relationships/groups/{id}/members/`.
///
/// Members are people (flat shape, no nested `person`), parsed straight into the
/// shared [ConnectionModel] so the contact picker renders them unchanged. The
/// `subtitle` falls out of `notes` (e.g. "Spending quality time").
class MembersListResponse {
  const MembersListResponse({required this.model});

  factory MembersListResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final map = data is Map<String, dynamic> ? data : const <String, dynamic>{};
    final rawResults = map['results'];

    final results = rawResults is List
        ? rawResults.whereType<Map<String, dynamic>>().map(_member).toList()
        : const <ConnectionModel>[];

    return MembersListResponse(
      model: ConnectionsListModel(
        count: (map['count'] as num?)?.toInt() ?? results.length,
        next: map['next'] as String?,
        previous: map['previous'] as String?,
        results: results,
      ),
    );
  }

  final ConnectionsListModel model;
}

ConnectionModel _member(Map<String, dynamic> json) {
  final id = (json['id'] as num?)?.toInt() ?? 0;
  final display = (json['display_name'] as String?)?.trim();
  final name = (display != null && display.isNotEmpty)
      ? display
      : [json['first_name'], json['last_name']]
          .whereType<String>()
          .where((s) => s.trim().isNotEmpty)
          .join(' ')
          .trim();

  return ConnectionModel(
    id: id,
    personId: id,
    name: name,
    email: json['email'] as String?,
    phone: json['phone'] as String?,
    avatar: json['avatar'] as String?,
    notes: json['notes'] as String?,
  );
}
