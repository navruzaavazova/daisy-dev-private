import 'package:auth/auth.dart';

abstract interface class SignUpRepository {
  Future<void> signUp(SignUpUseCaseParams params);

  Future<String?> resendOtp(ResendOtpUseCaseParams params);

  Future<bool?> verifyOtp(VerifyOtpUseCaseParams params);
}
