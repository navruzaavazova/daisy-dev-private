part of 'reset_password_bloc.dart';

@immutable
abstract class ResetPasswordEvent {
  const ResetPasswordEvent();
}

class SetResetPasswordEvent extends ResetPasswordEvent {
  const SetResetPasswordEvent({
    required this.email,
    required this.otpCode,
    required this.newPassword,
    required this.confirmPassword,
  });

  final String email;
  final String otpCode;
  final String newPassword;
  final String confirmPassword;
}

class ResetSendEvent extends ResetPasswordEvent {
  const ResetSendEvent();
}
