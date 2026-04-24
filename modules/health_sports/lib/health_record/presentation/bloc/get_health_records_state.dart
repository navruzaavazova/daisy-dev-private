part of 'get_health_records_bloc.dart';

@freezed
abstract class GetHealthRecordsState with _$GetHealthRecordsState {
  const factory GetHealthRecordsState({
    @Default(Statuses.initial) Statuses status,
    List<HealthRecordModel>? listHealthRecords,
    Failure? error,
  }) = _GetHealthRecordsState;
  const GetHealthRecordsState._();
}
