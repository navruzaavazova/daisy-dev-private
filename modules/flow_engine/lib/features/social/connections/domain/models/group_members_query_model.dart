/// Use-case params for `GET /relationships/groups/{id}/members/`.
class GroupMembersQueryModel {
  const GroupMembersQueryModel({
    required this.groupId,
    this.page,
    this.pageSize,
  });

  final int groupId;
  final int? page;
  final int? pageSize;
}
