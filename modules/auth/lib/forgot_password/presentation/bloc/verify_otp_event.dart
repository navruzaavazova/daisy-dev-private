part of 'verify_otp_bloc.dart';

@immutable
sealed class VerifyOtpEvent {
  const VerifyOtpEvent();
}

class SetVerifyOtpEvent extends VerifyOtpEvent {
  const SetVerifyOtpEvent({
    required this.email,
  });

  final String email;
}

class SetOtpCompletedEvent extends VerifyOtpEvent {
  const SetOtpCompletedEvent({
    required this.otpValue,
  });

  final String otpValue;
}

class ResetVerifyOtpEvent extends VerifyOtpEvent {
  const ResetVerifyOtpEvent();
}
