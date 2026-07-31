part of 'edit_relaxation_session_bloc.dart';

@freezed
abstract class EditRelaxationSessionState with _$EditRelaxationSessionState {
  const factory EditRelaxationSessionState({
    @Default(Statuses.initial) Statuses status,
    RelaxationSessionModel? session,
    String? message,
    Failure? error,
  }) = _EditRelaxationSessionState;

  const EditRelaxationSessionState._();
}
