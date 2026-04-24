part of 'edit_remove_health_record_bloc.dart';

@freezed
abstract class EditRemoveHealthRecordState with _$EditRemoveHealthRecordState {
  const factory EditRemoveHealthRecordState({
    @Default(Statuses.initial) Statuses status,
    HealthRecordModel? healthRecordModel,
    Failure? error,
  }) = _EditRemoveHealthRecordState;
  const EditRemoveHealthRecordState._();
}
