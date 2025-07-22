import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class ForgotPasswordRemoteDataSource {
  const ForgotPasswordRemoteDataSource({
    required ApiService apiService,
  }) : _apiService = apiService;

  final ApiService _apiService;

  Future<SendOtpResponseDto> sendOtp(SendOtpRequestDto request) async {
    return _apiService.post(
      Endpoints.requestResetPasswordOtp,
      body: request.toJson(),
      parser: ObjectParser(
        SendOtpResponseDto.fromJson,
      ),
    );
  }

  Future<VerifyOtpResponseDto> verifyOtp(VerifyOtpRequestDto request) async {
    return _apiService.post(
      Endpoints.verifyResetPasswordOtp,
      body: request.toJson(),
      parser: ObjectParser(
        VerifyOtpResponseDto.fromJson,
      ),
    );
  }

  Future<ResetPasswordResponseDto> resetPassword(
      ResetPasswordRequestDto request) async {
    return _apiService.post(
      Endpoints.resetPasswordConfirm,
      body: request.toJson(),
      parser: ObjectParser(
        ResetPasswordResponseDto.fromJson,
      ),
    );
  }
}
