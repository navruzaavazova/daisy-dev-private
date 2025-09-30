part of 'category_stats_bloc.dart';

@immutable
abstract class CategoryStatsEvent {
  const CategoryStatsEvent();
}


class SetCategoryStatsEvent extends CategoryStatsEvent {
  const SetCategoryStatsEvent({
    required this.startTime,
    required this.endTime,
    required this.categoryId,
  });
  final DateTime? startTime;
  final DateTime? endTime;
  final int? categoryId;
}
