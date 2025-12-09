part of 'apple_health_bloc.dart';

@immutable
abstract class AppleHealthEvent {
  const AppleHealthEvent();
}

class CheckPermission extends AppleHealthEvent {
  const CheckPermission();

}
class RequestPermission extends AppleHealthEvent {
  const RequestPermission();

}
class Import extends AppleHealthEvent {
  const Import();

}

class InitializeAppleHealth extends AppleHealthEvent {
  const InitializeAppleHealth();
}

