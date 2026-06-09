/// Query params for `GET /api/v1/relationships/connections/`.
///
/// `toJson` omits null entries so the request URL only carries the params the
/// caller actually set (matches `includeIfNull: false` on the codegen DTOs).
class ConnectionsQueryDto {
  const ConnectionsQueryDto({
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

  Map<String, dynamic> toJson() => {
        if (ordering != null) 'ordering': ordering,
        if (page != null) 'page': page,
        if (pageSize != null) 'page_size': pageSize,
        if (personName != null) 'person_name': personName,
        if (search != null) 'search': search,
        if (type != null) 'type': type,
      };
}
