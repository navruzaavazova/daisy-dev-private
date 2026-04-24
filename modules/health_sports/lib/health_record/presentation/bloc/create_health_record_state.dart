part of 'create_health_record_bloc.dart';

@freezed
abstract class CreateHealthRecordState with _$CreateHealthRecordState {
  const factory CreateHealthRecordState({
    @Default(Statuses.initial) Statuses status,
    HealthRecordModel? healthRecordModel,
    Failure? error,
  }) = _CreateHealthRecordState;
  const CreateHealthRecordState._();
}
