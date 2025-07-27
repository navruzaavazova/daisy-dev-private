part of 'verify_otp_bloc.dart';

@freezed
abstract class VerifyOtpState with _$VerifyOtpState {
  const factory VerifyOtpState({
    Failure? error,
    List<String>? errorDetail,
    @Default(Statuses.initial) Statuses status,
    final bool? otpValid,
    final String? otpValue,
  }) = _VerifyOtpState;
  const VerifyOtpState._();
}
