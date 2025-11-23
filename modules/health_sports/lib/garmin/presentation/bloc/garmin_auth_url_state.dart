part of 'garmin_auth_url_bloc.dart';

@freezed
abstract class GarminAuthUrlState with _$GarminAuthUrlState {
  const factory GarminAuthUrlState({
    Failure? error,
    GarminUrlModel? url,
    @Default(Statuses.initial) Statuses status,
  }) = _GarminAuthUrlState;
  const GarminAuthUrlState._();
}
