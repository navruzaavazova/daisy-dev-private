part of 'get_sub_category_stats_bloc.dart';

@immutable
abstract class GetSubCategoryStatsEvent {
  const GetSubCategoryStatsEvent();
}

class SetGetSubCategoryStatsEvent extends GetSubCategoryStatsEvent {
  const SetGetSubCategoryStatsEvent({
    this.startTime,
    this.endTime,
    this.categoryId,
  });
  final DateTime? startTime;
  final DateTime? endTime;
  final int? categoryId;
}
