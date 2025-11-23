part of 'verify_token_bloc.dart';

@freezed
abstract class VerifyTokenState with _$VerifyTokenState {
  const factory VerifyTokenState({
    Failure? error,
    String? details,
    String? token,
    @Default(Statuses.initial) Statuses status,
  }) = _VerifyTokenState;
  const VerifyTokenState._();
}
