import 'package:auth/auth.dart';

class SignUpRepositoryImpl implements SignUpRepository {
  const SignUpRepositoryImpl(
      {required SignUpRemoteDataSource remoteDataSource,
      required SignUpLocalDataSource localDataSource})
      : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  final SignUpRemoteDataSource _remoteDataSource;
  final SignUpLocalDataSource _localDataSource;
  @override
  Future<void> signUp(SignUpUseCaseParams params) async {
    final response = await _remoteDataSource.signUp(
      SignUpRequestDto(
        firstName: params.firstName,
        email: params.email,
        lastName: params.lastName,
        age: params.age,
        gender: params.gender,
        password: params.password,
        confirmPassword: params.confirmPassword,
      ),
    );
    if (response == null) {
      throw Exception('Sign up failed');
    }
    await _localDataSource.saveUserData(response);
  }

  @override
  Future<String?> resendOtp(ResendOtpUseCaseParams params) async {
    final response = await _remoteDataSource.resendOtp(
      ResendOtpRequestDto(
        email: params.email,
      ),
    );
    return response?.message;
  }

  @override
  Future<bool?> verifyOtp(VerifyOtpUseCaseParams params) async {
    final response = await _remoteDataSource.verifyOtp(
      VerifyOtpRequestDto(
        email: params.email,
        otpCode: params.otp,
      ),
    );
    return response?.otpValid;
  }
}
