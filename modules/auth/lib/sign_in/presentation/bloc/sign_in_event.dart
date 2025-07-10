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

class SetGoogleAuthEvent extends SignInEvent {
  const SetGoogleAuthEvent({
    required this.idToken,
  });
  final String idToken;
}

class GetGoogleTokenIdEvent extends SignInEvent {
  const GetGoogleTokenIdEvent();
}
