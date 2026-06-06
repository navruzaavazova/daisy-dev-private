class StatsQueryUseCaseParams {
  const StatsQueryUseCaseParams({
    this.startTime,
    this.endTime,
    this.categoryId,
    this.subCategoryId,
  });
  final DateTime? startTime;
  final DateTime? endTime;
  final int? categoryId;
  final int? subCategoryId;
}
