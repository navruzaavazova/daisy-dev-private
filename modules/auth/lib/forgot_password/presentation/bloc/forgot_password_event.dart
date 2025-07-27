part of 'forgot_password_bloc.dart';

@immutable
sealed class ForgotPasswordEvent {
  const ForgotPasswordEvent();
}

class SetSentOtpEvent extends ForgotPasswordEvent {
  const SetSentOtpEvent({
    required this.email,
  });

  final String email;
}

class ResetEmailEvent extends ForgotPasswordEvent {
  const ResetEmailEvent();
}
