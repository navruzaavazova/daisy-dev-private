import 'package:auth/auth.dart';

abstract interface class SignInRepository {
  Future<void> signIn(SignInUseCaseParams params);

  Future<void> googleAuth(GoogleAuthUseCaseParams params);

  Future<String?> getGoogleIdToken();
}
