part of 'sign_up_bloc.dart';

@freezed
abstract class SignUpState with _$SignUpState {
  const factory SignUpState({
    Failure? error,
    List<String>? name,
    List<String>? password,
    List<String>? email,
    List<String>? confirmPassword,
    @Default(Statuses.initial) Statuses signUpStatus,
  }) = _SignUpState;
  const SignUpState._();
}
