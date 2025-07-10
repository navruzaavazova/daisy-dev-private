part of 'sign_in_bloc.dart';

@freezed
abstract class SignInState with _$SignInState {
  const factory SignInState({
    Failure? error,
    @Default(Statuses.initial)Statuses signInStatus,
    @Default(Statuses.initial) Statuses googleSignInStatus,
    @Default(Statuses.initial) Statuses googleIdTokenStatus,
  }
  ) = _SignInState;
  const SignInState._();
}
