import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'get_sub_category_stats_event.dart';
part 'get_sub_category_stats_state.dart';
part 'get_sub_category_stats_bloc.freezed.dart';

class GetSubCategoryStatsBloc
    extends BaseBloc<GetSubCategoryStatsEvent, GetSubCategoryStatsState> {
  GetSubCategoryStatsBloc({
    required SubCategoryStatsUseCase subCategoryStatsUseCase,
  })  : _subCategoryStatsUseCase = subCategoryStatsUseCase,
        super(GetSubCategoryStatsState()) {
    on<SetGetSubCategoryStatsEvent>(_getSubCategoryStats);
  }

  final SubCategoryStatsUseCase _subCategoryStatsUseCase;


  Future<void> _getSubCategoryStats(SetGetSubCategoryStatsEvent event,
      Emitter<GetSubCategoryStatsState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _subCategoryStatsUseCase(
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
          subCategoryStats: s,
        ),
      ),
    );
  }
}
