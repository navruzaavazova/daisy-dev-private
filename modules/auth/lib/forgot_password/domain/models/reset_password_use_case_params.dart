import 'package:common_base/common_base.dart';

class ResetPasswordUseCaseParams extends Equatable {
  const ResetPasswordUseCaseParams({
    required this.email,
    required this.otpCode,
    required this.newPassword,
    required this.confirmPassword,
  });

  final String email;
  final String otpCode;
  final String newPassword;
  final String confirmPassword;

  @override
  List<Object?> get props => [
        email,
        otpCode,
        newPassword,
        confirmPassword,
      ];
}
