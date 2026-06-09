part of 'verify_code_bloc.dart';

@freezed
abstract class VerifyCodeState with _$VerifyCodeState {
  const factory VerifyCodeState({
    @Default(Statuses.initial) Statuses verifyCodeStatus,
    @Default(Statuses.initial) Statuses resendCodeStatus,
    @Default(Statuses.initial) Statuses autoSignInStatus,
    Failure? error,
    String? errorMessage,
    bool? otpValid,
  }) = _VerifyCodeState;
  const VerifyCodeState._();
}
