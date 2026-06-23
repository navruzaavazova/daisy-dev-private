part of 'sign_in_bloc.dart';

@freezed
abstract class SignInState with _$SignInState {
  const factory SignInState({
    Failure? error,
    String? message,
    String? nonFieldError,
    @Default(Statuses.initial) Statuses signInStatus,
  }) = _SignInState;
  const SignInState._();
}
