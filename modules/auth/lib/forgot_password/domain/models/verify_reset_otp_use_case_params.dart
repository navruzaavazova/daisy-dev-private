import 'package:common_base/common_base.dart';

class VerifyResetOtpUseCaseParams extends Equatable {
  const VerifyResetOtpUseCaseParams({
    required this.email,
    required this.otpCode,
  });

  final String email;
  final String otpCode;

  @override
  List<Object?> get props => [
        email,
        otpCode,
      ];
}
