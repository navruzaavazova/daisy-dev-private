import 'package:auth/auth.dart';
import 'package:network/network.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class AppleAuthService {
  /// TODO: убрать AppleSignInResult в domain, и Exception тоже заменить на Failure
  Future<AppleSignInResult> signInWithApple() async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final idToken = credential.identityToken;
      if (idToken == null) {
        throw Exception('Apple Sign-In failed: identityToken is null');
      }

      return AppleSignInResult(
        idToken: idToken,
        name: credential.givenName ?? 'user',
      );
    } catch (e) {
      throw CustomFailure(
        title: 'Sign In with Apple error: $e',
      );
    }
  }
}
