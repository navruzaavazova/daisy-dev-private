part of 'sign_in_bloc.dart';

@freezed
abstract class SignInState with _$SignInState {
  const factory SignInState({
    Failure? error,
    List<String>? nonFieldErrors,
    @Default(Statuses.initial) Statuses signInStatus,
  }) = _SignInState;
  const SignInState._();
}
