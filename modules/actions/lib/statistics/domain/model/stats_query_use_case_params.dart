class StatsQueryUseCaseParams {
  const StatsQueryUseCaseParams({
    this.startTime,
    this.endTime,
    this.categoryId,
    this.subCategoryId,
    this.source,
  });
  final DateTime? startTime;
  final DateTime? endTime;
  final int? categoryId;
  final int? subCategoryId;
  final String? source;
}
