part of 'google_fit_bloc.dart';

@freezed
abstract class GoogleFitState with _$GoogleFitState {
  const factory GoogleFitState({
    Failure? error,
    final bool? permissionGranted,
    @Default(Statuses.initial) Statuses status,
  }) = _GoogleFitState;
  const GoogleFitState._();
}
