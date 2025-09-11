part of 'create_activity_bloc.dart';


@freezed
abstract class CreateActivityState with _$CreateActivityState {
  const factory CreateActivityState({
    @Default(Statuses.initial) Statuses status,
    ActivityResponseModel? activities,
    DateTime? startDate,
    DateTime? endDate,
    List<String>? eventError,
    Failure? error,
  }) = _CreateActivityState;
  const CreateActivityState._();
}