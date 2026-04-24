import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

part 'get_health_records_event.dart';
part 'get_health_records_state.dart';
part 'get_health_records_bloc.freezed.dart';

class GetHealthRecordsBloc
    extends BaseBloc<GetHealthRecordsEvent, GetHealthRecordsState> {
  GetHealthRecordsBloc({
    required GetHealthRecordsUseCase getHealthRecordsUseCase,
  })  : _getHealthRecordsUseCase = getHealthRecordsUseCase,
        super(GetHealthRecordsState()) {
    on<FetchHealthRecordsEvent>(_getHealthRecords);
  }

  final GetHealthRecordsUseCase _getHealthRecordsUseCase;

  Future<void> _getHealthRecords(
    FetchHealthRecordsEvent event,
    Emitter<GetHealthRecordsState> emit,
  ) async {
    emit(
      state.copyWith(status: Statuses.loading),
    );

    final result = await _getHealthRecordsUseCase(
      HealthRecordQueryUseCaseParams(
        activityId: event.activityId,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          listHealthRecords: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
