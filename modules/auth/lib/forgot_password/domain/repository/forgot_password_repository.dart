import 'package:auth/auth.dart';

abstract interface class ForgotPasswordRepository {
  Future<void> sendOtp(SendOtpUseCaseParams params);

  Future<bool> verifyOtp(VerifyOtpUseCaseParams params);

  Future<void> resetPassword(ResetPasswordUseCaseParams params);
}
