part of 'whoop_url_bloc.dart';

@freezed
abstract class WhoopUrlState with _$WhoopUrlState {
  const factory WhoopUrlState({
    Failure? error,
    WhoopUrlModel? url,
    @Default(Statuses.initial) Statuses status,
  }) = _WhoopUrlState;
  const WhoopUrlState._();
}
