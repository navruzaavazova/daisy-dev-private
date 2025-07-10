import 'package:common_base/common_base.dart';

class SignUpUseCaseParams extends Equatable {
  const SignUpUseCaseParams({
    required this.firstName,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });
  final String firstName;
  final String email;
  final String password;
  final String confirmPassword;

  @override
  List<Object?> get props => [email, password];
}
