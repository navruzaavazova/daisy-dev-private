part of 'sign_up_form_bloc.dart';

@freezed
abstract class SignUpFormState with _$SignUpFormState {
  const factory SignUpFormState({
    Failure? error,
    String? email,
    String? name,
    int? age,
    String? gender,
    String? errorMessage,
    String? password,
  }) = _SignUpFormState;
  const SignUpFormState._();
}
