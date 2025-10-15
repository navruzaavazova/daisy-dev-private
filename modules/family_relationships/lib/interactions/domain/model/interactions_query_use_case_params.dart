class InteractionsQueryUseCaseParams {
  const InteractionsQueryUseCaseParams({
    this.createdAtFrom,
    this.createdAtTo,
    this.interactionType,
    this.ordering,
    this.page,
    this.pageSize,
    this.status,
  });
  final DateTime? createdAtFrom;
  final DateTime? createdAtTo;
  final String? interactionType;
  final String? ordering;
  final int? page;
  final int? pageSize;
  final String? status;
}
