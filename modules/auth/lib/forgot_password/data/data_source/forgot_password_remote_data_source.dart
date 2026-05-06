import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class ForgotPasswordRemoteDataSource {
  const ForgotPasswordRemoteDataSource({
    required ApiService apiService,
  }) : _apiService = apiService;

  final ApiService _apiService;

  Future<SendOtpDto?> sendOtp(SendOtpRequestDto request) async {
    final result = await _apiService.post<SendOtpResponse>(
      Endpoints.requestResetPasswordOtp,
      body: request.toJson(),
      parser: ObjectParser(
        SendOtpResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<VerifyResetOtpDto?> verifyResetOtp(VerifyResetOtpRequestDto request) async {
    final result = await _apiService.post<VerifyResetOtpResponse>(
      Endpoints.verifyResetPasswordOtp,
      body: request.toJson(),
      parser: ObjectParser(
        VerifyResetOtpResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<ResetPasswordDto?> resetPassword(
      ResetPasswordRequestDto request) async {
    final result = await _apiService.post<ResetPasswordResponse>(
      Endpoints.resetPasswordConfirm,
      body: request.toJson(),
      parser: ObjectParser(
        ResetPasswordResponse.fromJson,
      ),
    );
    return result.data;
  }
}
