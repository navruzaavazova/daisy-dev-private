part of 'sign_up_bloc.dart';

@freezed
abstract class SignUpState with _$SignUpState {
  const factory SignUpState({
    Failure? error,
    @Default(Statuses.initial) Statuses signUpStatus,
    String? name,
    String? email,
    String? isActive
  }) = _SignUpState;
  const SignUpState._();
}
