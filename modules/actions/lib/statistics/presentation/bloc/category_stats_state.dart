part of 'category_stats_bloc.dart';

@freezed
abstract class CategoryStatsState with _$CategoryStatsState {
  const factory CategoryStatsState({
    @Default(Statuses.initial) Statuses status,
    List<CategoryStatsResponseModel>? categoryStats,
    Failure? error,
  }) = _CategoryStatsState;
  const CategoryStatsState._();
}
