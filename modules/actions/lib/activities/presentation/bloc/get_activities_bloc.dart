import 'package:actions/actions.dart';
import 'package:bloc/bloc.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:meta/meta.dart';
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
      FetchActivitiesEvent event, Emitter<GetActivitiesState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _getListUseCase(
      NoParams(),
    );
    result;

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          activities: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
