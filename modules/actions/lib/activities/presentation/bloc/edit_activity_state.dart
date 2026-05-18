part of 'edit_activity_bloc.dart';

@freezed
abstract class EditActivityState with _$EditActivityState {
  const factory EditActivityState({
    @Default(Statuses.initial) Statuses editStatus,
    ActivityResponseModel? activities,
    @Default(Statuses.initial) Statuses deleteStatus,
    DateTime? startDate,
    DateTime? endDate,
    String? message,
    Failure? error,
  }) = _EditActivityState;
  const EditActivityState._();
}
