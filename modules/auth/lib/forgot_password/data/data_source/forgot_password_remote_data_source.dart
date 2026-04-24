import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class ForgotPasswordRemoteDataSource {
  const ForgotPasswordRemoteDataSource({
    required ApiService apiService,
  }) : _apiService = apiService;

  final ApiService _apiService;

  Future<SendOtpResponse> sendOtp(SendOtpRequestDto request) async {
    return _apiService.post(
      Endpoints.requestResetPasswordOtp,
      body: request.toJson(),
      parser: ObjectParser(
        SendOtpResponse.fromJson,
      ),
    );
  }

  Future<VerifyOtpResponse> verifyOtp(VerifyOtpRequestDto request) async {
    return _apiService.post(
      Endpoints.verifyResetPasswordOtp,
      body: request.toJson(),
      parser: ObjectParser(
        VerifyOtpResponse.fromJson,
      ),
    );
  }

  Future<ResetPasswordResponse> resetPassword(
      ResetPasswordRequestDto request) async {
    return _apiService.post(
      Endpoints.resetPasswordConfirm,
      body: request.toJson(),
      parser: ObjectParser(
        ResetPasswordResponse.fromJson,
      ),
    );
  }
}
