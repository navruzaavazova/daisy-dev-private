class StatsQueryDto {
  const StatsQueryDto({
    this.startTime,
    this.endTime,
    this.categoryId,
  });

  final DateTime? startTime;
  final DateTime? endTime;
  final int? categoryId;

  Map<String, dynamic> toQuery() {
    final query = <String, dynamic>{
      'start_time': startTime?.toUtc().toIso8601String(),
      'end_time': endTime?.toUtc().toIso8601String(),
      'category_id': categoryId,
    };

    query.removeWhere((_, v) => v == null);
    return query;
  }
}
