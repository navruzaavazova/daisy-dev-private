part of 'apple_health_bloc.dart';

@freezed
abstract class AppleHealthState with _$AppleHealthState {
  const factory AppleHealthState({
    Failure? error,
    final bool? permissionGranted,
    @Default(Statuses.initial) Statuses status,
  }) = _AppleHealthState;
  const AppleHealthState._();
}
