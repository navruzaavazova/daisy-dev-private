part of 'sign_in_bloc.dart';

@immutable
sealed class SignInEvent {
  const SignInEvent();
}

class SetSignInEvent extends SignInEvent {
  const SetSignInEvent({
    required this.email,
    required this.password,
  });

  final String email;
  final String password;
}

class SignInResetEvent extends SignInEvent {
  const SignInResetEvent();
}
