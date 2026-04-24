import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

part 'create_health_record_event.dart';
part 'create_health_record_state.dart';
part 'create_health_record_bloc.freezed.dart';

class CreateHealthRecordBloc
    extends BaseBloc<CreateHealthRecordEvent, CreateHealthRecordState> {
  CreateHealthRecordBloc({
    required CreateHealthRecordUseCase createHealthRecordUseCase,
  })  : _createHealthRecordUseCase = createHealthRecordUseCase,
        super(CreateHealthRecordState()) {
    on<SetCreateHealthRecordEvent>(_createHealthRecord);
  }

  final CreateHealthRecordUseCase _createHealthRecordUseCase;

  Future<void> _createHealthRecord(
    SetCreateHealthRecordEvent event,
    Emitter<CreateHealthRecordState> emit,
  ) async {
    emit(
      state.copyWith(status: Statuses.loading),
    );

    final result = await _createHealthRecordUseCase(
      CreateHealthRecordUseCaseParams(
        user: event.user,
        activity: event.activity,
        source: event.source,
        value: event.value,
        unit: event.unit,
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
          healthRecordModel: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
