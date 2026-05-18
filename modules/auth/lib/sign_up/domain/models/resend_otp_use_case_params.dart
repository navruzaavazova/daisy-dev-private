import 'package:common_base/common_base.dart';

class ResendOtpUseCaseParams extends Equatable {
  const ResendOtpUseCaseParams({
    required this.email,
  });
  final String email;

  @override
  List<Object?> get props => [email];
}