import 'package:common_base/common_base.dart';

class SignUpUseCaseParams extends Equatable {
  const SignUpUseCaseParams({
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.gender,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });
  final String firstName;
  final String lastName;
  final int age;
  final String gender;
  final String email;
  final String password;
  final String confirmPassword;

  @override
  List<Object?> get props => [email, password];
}
