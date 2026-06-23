part of 'splash_bloc.dart';

@freezed
abstract class SplashState with _$SplashState {
  const factory SplashState({
    Failure? error,
    SplashSessionResult? session,
    @Default(Statuses.initial) Statuses status,
  }) = _SplashState;
  const SplashState._();
}
