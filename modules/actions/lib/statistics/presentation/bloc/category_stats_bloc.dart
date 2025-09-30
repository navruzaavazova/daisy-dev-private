import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'category_stats_event.dart';
part 'category_stats_state.dart';
part 'category_stats_bloc.freezed.dart';

class CategoryStatsBloc
    extends BaseBloc<CategoryStatsEvent, CategoryStatsState> {
  CategoryStatsBloc({required CategoryStatsUseCase categoryStatsUseCase})
      : _categoryStatsUseCase = categoryStatsUseCase,
        super(CategoryStatsState()) {
    on<SetCategoryStatsEvent>(_getCategoryStats);
  }

  final CategoryStatsUseCase _categoryStatsUseCase;

  Future<void> _getCategoryStats(
      SetCategoryStatsEvent event, Emitter<CategoryStatsState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _categoryStatsUseCase(
      StatsQueryUseCaseParams(
        startTime: event.startTime,
        endTime: event.endTime,
        categoryId: event.categoryId,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          status: Statuses.success,
          categoryStats: s,
        ),
      ),
    );
  }
}
