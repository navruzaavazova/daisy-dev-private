import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'get_activities_event.dart';
part 'get_activities_state.dart';
part 'get_activities_bloc.freezed.dart';

class GetActivitiesBloc
    extends BaseBloc<GetActivitiesEvent, GetActivitiesState> {
  GetActivitiesBloc({required GetActivitiesUseCase getListUseCase})
      : _getListUseCase = getListUseCase,
        super(GetActivitiesState()) {
    on<FetchActivitiesEvent>(_getList);
  }

  final GetActivitiesUseCase _getListUseCase;

  Future<void> _getList(
    FetchActivitiesEvent event,
    Emitter<GetActivitiesState> emit,
  ) async {
    if (event.page == 1 || event.page == null) {
      emit(
        state.copyWith(
          status: Statuses.loading,
        ),
      );
    }

    final result = await _getListUseCase(
      ActivitiesQueryModel(
          category: event.categoryId,
          page: event.page,
          pageSize: event.pageSize,
          ordering: event.ordering,
          startDateFrom: event.startDate,
          endToDate: event.endDate,
          includeHealthRecords: event.includeHealthRecords),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) {
        if (event.page == 1 || state.activities == null) {
          emit(
            state.copyWith(
              activities: s,
              status: Statuses.success,
            ),
          );
        } else {
          final previousResults = state.activities?.results ?? [];
          final newResults = s.results;

          final mergedResults = [
            ...previousResults,
            ...newResults,
          ];

          final updatedList = s.copyWith(results: mergedResults);

          emit(
            state.copyWith(
              activities: updatedList,
              status: Statuses.success,
            ),
          );
        }
      },
    );
  }
}
