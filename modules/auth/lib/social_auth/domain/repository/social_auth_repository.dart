import 'package:auth/auth.dart';

abstract interface class SocialAuthRepository {

  Future<void> googleAuth(GoogleAuthUseCaseParams params);

  Future<String?> getGoogleIdToken();

  Future<void> appleAuth(AppleAuthUseCaseParams params);

  Future<AppleSignInResult> getAppleData();
}
