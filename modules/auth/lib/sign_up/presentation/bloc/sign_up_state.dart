part of 'sign_up_bloc.dart';

@freezed
abstract class SignUpState with _$SignUpState {
  const factory SignUpState({
    Failure? error,
    String? errorMessage,
    @Default(Statuses.initial) Statuses signUpStatus,
  }) = _SignUpState;
  const SignUpState._();
}
