part of 'social_auth_bloc.dart';

@freezed
abstract class SocialAuthState with _$SocialAuthState {
  const factory SocialAuthState({
    Failure? error,
    @Default(Statuses.initial) Statuses signInStatus,
    @Default(Statuses.initial) Statuses googleSignInStatus,
    @Default(Statuses.initial) Statuses googleIdTokenStatus,
    @Default(Statuses.initial) Statuses appleStatus,
    @Default(Statuses.initial) Statuses appleDataStatus,
  }) = _SocialAuthState;
  const SocialAuthState._();
}
