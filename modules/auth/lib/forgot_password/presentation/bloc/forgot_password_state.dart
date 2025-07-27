part of 'forgot_password_bloc.dart';

@freezed
abstract class ForgotPasswordState with _$ForgotPasswordState {
  const factory ForgotPasswordState({
    Failure? error,
    List<String>? emailError,
    @Default(Statuses.initial) Statuses status,
  }) = _ForgotPasswordState;
  const ForgotPasswordState._();
}
