import 'package:flow_engine/features/social/groups/domain/models/social_group.dart';

/// Response for `GET /relationships/groups/`.
///
/// Hand-parsed (flow_engine ships without codegen). Only `id` + `name` from each
/// `data.results[*]` are read; everything else is ignored.
class GroupsListResponse {
  const GroupsListResponse({required this.groups});

  factory GroupsListResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final map = data is Map<String, dynamic> ? data : const <String, dynamic>{};
    final rawResults = map['results'];

    final groups = rawResults is List
        ? rawResults
            .whereType<Map<String, dynamic>>()
            .map(
              (e) => SocialGroup(
                id: (e['id'] as num?)?.toInt() ?? 0,
                name: e['name'] as String? ?? '',
              ),
            )
            .where((g) => g.id != 0 && g.name.isNotEmpty)
            .toList()
        : const <SocialGroup>[];

    return GroupsListResponse(groups: groups);
  }

  final List<SocialGroup> groups;
}
