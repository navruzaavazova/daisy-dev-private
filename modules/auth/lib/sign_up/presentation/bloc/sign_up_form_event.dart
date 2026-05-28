part of 'sign_up_form_bloc.dart';

@immutable
sealed class SignUpFormEvent {
  const SignUpFormEvent();
}
class EmailSignUpFormEvent extends SignUpFormEvent {
  const EmailSignUpFormEvent({
    required this.email,
  });
  final String email;
}

class NameSignUpFormEvent extends SignUpFormEvent {
  const NameSignUpFormEvent({
    required this.name,
  });
  final String name;
}

class AgeSignUpFormEvent extends SignUpFormEvent {
  const AgeSignUpFormEvent({
    required this.age,
  });
  final int age;
}

class GenderSignUpFormEvent extends SignUpFormEvent {
  const GenderSignUpFormEvent({
    required this.gender,
  });
  final String gender;
}

class SetPasswordSignUpFormEvent extends SignUpFormEvent {
  const SetPasswordSignUpFormEvent({required this.password});
  final String password;
}