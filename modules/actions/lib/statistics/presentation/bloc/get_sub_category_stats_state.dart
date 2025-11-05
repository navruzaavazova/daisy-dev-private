part of 'get_sub_category_stats_bloc.dart';

@freezed

abstract class GetSubCategoryStatsState with _$GetSubCategoryStatsState {
  const factory GetSubCategoryStatsState({
    @Default(Statuses.initial) final Statuses status,
    final List<SubCategoryStatsModel>? subCategoryStats,
    final Failure? error,
  }) = _GetSubCategoryStatsState;
  const GetSubCategoryStatsState._();
}