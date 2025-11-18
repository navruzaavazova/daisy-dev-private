part of 'google_auth_bloc.dart';

@freezed
abstract class GoogleAuthState with _$GoogleAuthState {
  const factory GoogleAuthState({
    Failure? error,
    final bool? isAuthorized,
    @Default(Statuses.initial) Statuses status,
  }) = _GoogleAuthState;
  const GoogleAuthState._();
}
