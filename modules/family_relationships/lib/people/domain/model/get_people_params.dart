/// Query parameters for fetching a page of the people directory.
class GetPeopleParams {
  const GetPeopleParams({
    this.search,
    this.ordering,
    this.page,
    this.pageSize,
  });

  /// Free-text search across name/email/phone.
  final String? search;

  /// API ordering key (e.g. `-updated_at` for most-recently-touched first).
  final String? ordering;
  final int? page;
  final int? pageSize;
}
