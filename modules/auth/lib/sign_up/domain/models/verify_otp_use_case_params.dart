import 'package:common_base/common_base.dart';

class VerifyOtpUseCaseParams extends Equatable {
  const VerifyOtpUseCaseParams({
    required this.email,
    required this.otp,
  });
  final String email;
  final String otp;

  @override
  List<Object?> get props => [email, otp];
}