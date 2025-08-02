part of 'splash_bloc.dart';

@immutable
abstract class SplashEvent {
  const SplashEvent();
}

class SetSplashEvent extends SplashEvent {
  const SetSplashEvent();
}
