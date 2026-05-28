part of 'verify_code_bloc.dart';

@immutable
sealed class VerifyCodeEvent {
  const VerifyCodeEvent();
}

class SetVerifyCodeEvent extends VerifyCodeEvent {
  const SetVerifyCodeEvent({required this.email, required this.otp});
  final String email;
  final String otp;
}

class ResendCodeEvent extends VerifyCodeEvent {
  const ResendCodeEvent({
    required this.email,
  });
  final String email;
}

class SetAutoSignInCredentialsEvent extends VerifyCodeEvent {
  const SetAutoSignInCredentialsEvent({
    required this.email,
    required this.password,
  });
  final String email;
  final String password;
}
