/// A relationship group from `GET /relationships/groups/`.
///
/// Hand-parsed (no codegen). The API's `icon`/`color` fields are intentionally
/// ignored — the app maps its own design-system icon/colour per group.
class GroupDto {
  const GroupDto({
    required this.id,
    required this.name,
    required this.memberCount,
    required this.weeklyTargetInteractions,
  });

  factory GroupDto.fromJson(Map<String, dynamic> json) => GroupDto(
        id: json['id'] as int,
        name: json['name'] as String? ?? '',
        memberCount: json['member_count'] as int? ?? 0,
        weeklyTargetInteractions:
            json['weekly_target_interactions'] as int? ?? 0,
      );

  final int id;
  final String name;
  final int memberCount;
  final int weeklyTargetInteractions;
}
