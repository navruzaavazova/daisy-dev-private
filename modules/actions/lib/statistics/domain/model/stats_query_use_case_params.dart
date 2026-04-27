class StatsQueryUseCaseParams {
  const StatsQueryUseCaseParams({
    this.startTime,
    this.endTime,
    this.categoryId,
  });
  final DateTime? startTime;
  final DateTime? endTime;
  final int? categoryId;
}
