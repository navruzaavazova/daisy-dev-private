part of 'social_auth_bloc.dart';

@immutable
abstract class SocialAuthEvent {
  const SocialAuthEvent();
}

class SetGoogleAuthEvent extends SocialAuthEvent {
  const SetGoogleAuthEvent({
    required this.idToken,
  });
  final String idToken;
}

class GetGoogleTokenIdEvent extends SocialAuthEvent {
  const GetGoogleTokenIdEvent();
}

class SetAppleAuthEvent extends SocialAuthEvent {
  const SetAppleAuthEvent({
    required this.result,
  });
  final AppleSignInResult result;
}

class GetAppleDataEvent extends SocialAuthEvent {
  const GetAppleDataEvent();
}
