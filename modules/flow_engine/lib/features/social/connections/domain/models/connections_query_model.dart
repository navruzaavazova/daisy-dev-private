/// Use-case-facing query params for fetching connections.
class ConnectionsQueryModel {
  const ConnectionsQueryModel({
    this.ordering,
    this.page,
    this.pageSize,
    this.personName,
    this.search,
    this.type,
  });

  final String? ordering;
  final int? page;
  final int? pageSize;
  final String? personName;
  final String? search;
  final String? type;
}
