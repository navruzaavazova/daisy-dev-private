/// Query parameters for fetching a page of a group's members.
class GetGroupMembersParams {
  const GetGroupMembersParams({
    required this.groupId,
    this.page,
    this.pageSize,
  });

  final int groupId;
  final int? page;
  final int? pageSize;
}
