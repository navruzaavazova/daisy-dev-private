import 'package:auth/auth.dart';

abstract interface class SignInRepository {
  Future<void> signIn(SignInUseCaseParams params);
}
