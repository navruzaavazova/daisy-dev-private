import 'package:auth/auth.dart';

abstract interface class SignUpRepository {
  Future<void> signUp(SignUpUseCaseParams params);
}
