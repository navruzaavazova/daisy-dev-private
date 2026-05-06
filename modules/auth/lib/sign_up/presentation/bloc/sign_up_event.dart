part of 'sign_up_bloc.dart';

@immutable
sealed class SignUpEvent {
  const SignUpEvent();
}

class SetSignUpEvent extends SignUpEvent {
  const SetSignUpEvent({
    required this.firstName,
    required this.email,
    required this.lastName,
    required this.age,
    required this.gender,
    required this.password,
    required this.confirmPassword,
  });

  final String firstName;
  final String lastName;
  final int age;
  final String gender;
  final String email;
  final String password;
  final String confirmPassword;
}

class SignUpResetEvent extends SignUpEvent {
  const SignUpResetEvent();
}
