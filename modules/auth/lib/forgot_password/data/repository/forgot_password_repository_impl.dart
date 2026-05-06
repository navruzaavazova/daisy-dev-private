import 'package:auth/auth.dart';

class ForgotPasswordRepositoryImpl implements ForgotPasswordRepository {
  const ForgotPasswordRepositoryImpl({
    required ForgotPasswordRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final ForgotPasswordRemoteDataSource _remoteDataSource;
  @override
  Future<void> resetPassword(ResetPasswordUseCaseParams params) =>
      _remoteDataSource.resetPassword(
        ResetPasswordRequestDto(
          email: params.email,
          otpCode: params.otpCode,
          newPassword: params.newPassword,
          confirmPassword: params.confirmPassword,
        ),
      );

  @override
  Future<void> sendOtp(SendOtpUseCaseParams params) =>
      _remoteDataSource.sendOtp(
        SendOtpRequestDto(
          email: params.email,
        ),
      );

  @override
  Future<bool> verifyResetOtp(VerifyResetOtpUseCaseParams params) async {
    final response = await _remoteDataSource.verifyResetOtp(
      VerifyResetOtpRequestDto(
        email: params.email,
        otpCode: params.otpCode,
      ),
    );
    if(response == null) {
      throw Exception('OTP verification failed');
    }
    return response.otpValid;
  }
}
