part of 'reset_password_bloc.dart';

@freezed
abstract class ResetPasswordState with _$ResetPasswordState {
  const factory ResetPasswordState({
    final Failure? error,
    @Default(Statuses.initial) Statuses status,
    final String? message,
  }) = _ResetPasswordState;
  const ResetPasswordState._();
}
