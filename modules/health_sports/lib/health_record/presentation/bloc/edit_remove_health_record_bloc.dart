import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

part 'edit_remove_health_record_event.dart';
part 'edit_remove_health_record_state.dart';
part 'edit_remove_health_record_bloc.freezed.dart';

class EditRemoveHealthRecordBloc
    extends BaseBloc<EditRemoveHealthRecordEvent, EditRemoveHealthRecordState> {
  EditRemoveHealthRecordBloc({
    required EditHealthRecordUseCase editHealthRecordUseCase,
    required DeleteHealthRecordUseCase deleteHealthRecordUseCase,
  })  : _editHealthRecordUseCase = editHealthRecordUseCase,
        _deleteHealthRecordUseCase = deleteHealthRecordUseCase,
        super(EditRemoveHealthRecordState()){
    on<EditHealthRecordEvent>(_editHealthRecord);
    on<RemoveHealthRecordEvent>(_removeHealthRecord);
        }

  final EditHealthRecordUseCase _editHealthRecordUseCase;
  final DeleteHealthRecordUseCase _deleteHealthRecordUseCase;

  Future<void> _editHealthRecord(
    EditHealthRecordEvent event,
    Emitter<EditRemoveHealthRecordState> emit,
  ) async {
    emit(
      state.copyWith(status: Statuses.loading),
    );

    final result = await _editHealthRecordUseCase(
      EditHealthRecordUseCaseParams(
        id: event.id,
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

  Future<void> _removeHealthRecord(
    RemoveHealthRecordEvent event,
    Emitter<EditRemoveHealthRecordState> emit,
  ) async {
    emit(
      state.copyWith(status: Statuses.loading),
    );

    final result = await _deleteHealthRecordUseCase(
      IdHealthRecordUseCaseParams(
        id: event.id,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (_) => emit(
        state.copyWith(
          status: Statuses.success,
        ),
      ),
    );
  }
}
