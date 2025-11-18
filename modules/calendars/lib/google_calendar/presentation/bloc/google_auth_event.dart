part of 'google_auth_bloc.dart';

@immutable
abstract class GoogleAuthEvent {
  const GoogleAuthEvent();
}

class CheckGoogleAuthStatus extends GoogleAuthEvent {
  const CheckGoogleAuthStatus();
}

class CompleteGoogleAuth extends GoogleAuthEvent {
  const CompleteGoogleAuth(this.authCode);
  final String authCode;
}
