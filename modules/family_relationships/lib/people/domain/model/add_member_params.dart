/// Params for adding a member: creates a person, then adds them to group
/// [groupId] via `POST /relationships/groups/{id}/members/add/`.
class AddMemberParams {
  const AddMemberParams({
    required this.groupId,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
    this.avatarPath,
    this.birthday,
    this.location,
    this.notes,
  });

  final int groupId;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phone;

  /// Local file path of the chosen avatar image.
  final String? avatarPath;

  /// ISO date string, `YYYY-MM-DD`.
  final String? birthday;
  final String? location;
  final String? notes;
}
