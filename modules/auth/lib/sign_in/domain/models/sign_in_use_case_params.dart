import 'package:common_base/common_base.dart';

class SignInUseCaseParams extends Equatable {
  const SignInUseCaseParams({
    required this.email,
    required this.password,
  });
  final String email;
  final String password;

  @override
  List<Object?> get props => [
    email,
    password
  ];
}
