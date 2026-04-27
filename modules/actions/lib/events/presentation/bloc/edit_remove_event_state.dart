part of 'edit_remove_event_bloc.dart';

@freezed
abstract class EditRemoveEventState with _$EditRemoveEventState {
  const factory EditRemoveEventState({
    @Default(Statuses.initial) Statuses editStatus,
    EventResponseModel? eventModel,
    @Default(Statuses.initial) Statuses deleteStatus,
    DateTime? startDate,
    DateTime? endDate,
    Failure? error,
  }) = _EditRemoveEventState;
  const EditRemoveEventState._();
}
