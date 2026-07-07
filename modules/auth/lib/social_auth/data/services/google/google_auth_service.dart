import 'dart:io';

import 'package:common_base/common_base.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:network/network.dart';

class GoogleOauthTokens {
  const GoogleOauthTokens({
    this.idToken,
    this.accessToken,
    this.serverAuthCode,
  });
  final String? idToken;
  final String? accessToken;
  final String? serverAuthCode;
}

class GoogleAuthService {
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  bool _isInitialized = false;
  GoogleSignInAccount? _currentUser;

  GoogleSignInAccount? get currentUser => _currentUser;
  bool get isSignedIn => _firebaseAuth.currentUser != null;

  Future<void> _ensureInitialized() async {
    if (!_isInitialized) {
      await _googleSignIn.initialize(
          clientId: Platform.isIOS ? googleIosClientID : null);

      _isInitialized = true;
    }
  }

  Future<GoogleSignInAccount> _ensureInitializedWithServer() async {
    if (!_isInitialized) {
      await _googleSignIn.initialize(
          clientId: Platform.isIOS ? googleIosClientID : null,
          serverClientId: googleWebClientID);

      _isInitialized = true;
    }
    GoogleSignInAccount? account =
        await _googleSignIn.attemptLightweightAuthentication();

    // 2) Если не вышло — интерактивный вход (вызывай из onPressed)
    if (account == null) {
      if (_googleSignIn.supportsAuthenticate()) {
        account = await _googleSignIn.authenticate(
          scopeHint: const ['email'], // подсказка (не скоупы)
        );
      } else {
        throw const CustomFailure(
          title: 'Google sign-in is not available on this device.',
        );
      }
    }

    // Сохраним, если нужно для совместимости
    _currentUser = account;
    return account;
  }

// Обновлённый метод — опираемся на аккаунт, возвращённый _ensureInitializedWithServer():
  Future<GoogleOauthTokens> signInAndAuthorizeCalendar() async {
    try {
      final user = await _ensureInitializedWithServer(); // <-- НЕ _currentUser!

      // 1) Запрашиваем access token на нужные скоупы (Calendar)
      final scopesAuth = await user.authorizationClient.authorizeScopes(const [
        'email',
        'https://www.googleapis.com/auth/calendar',
      ]);
      final accessToken = scopesAuth.accessToken;

      // 2) Запрашиваем серверный код для обмена на бэкенде
      final serverAuth = await user.authorizationClient.authorizeServer(const [
        'email',
        'https://www.googleapis.com/auth/calendar',
      ]);
      final serverAuthCode = serverAuth?.serverAuthCode;
      if (serverAuthCode == null) {
        throw const CustomFailure(
          title: 'Google sign-in failed. Please try again.',
        );
      }

      // 3) Берём ID-токен для Firebase (в v7 в authentication — только idToken)
      final googleAuth = user.authentication;
      final idToken = googleAuth.idToken;
      if (idToken == null) {
        throw const CustomFailure(
          title: 'Google sign-in failed. Please try again.',
        );
      }

      // 4) Логин в Firebase (accessToken можно не передавать, но если есть — ок)
      final credential = GoogleAuthProvider.credential(
        idToken: idToken,
        accessToken: accessToken,
      );
      await _firebaseAuth.signInWithCredential(credential);

      return GoogleOauthTokens(
        idToken: idToken,
        accessToken: accessToken,
        serverAuthCode: serverAuthCode,
      );
    } on GoogleSignInException catch (_) {
      throw const CustomFailure(
        title: 'Google sign-in failed. Please try again.',
      );
    } catch (_) {
      throw const CustomFailure(
        title: 'Google sign-in failed. Please try again.',
      );
    }
  }

  Future<String?> getGoogleIdToken() async {
    try {
      await _ensureInitialized();
      final account = await _googleSignIn.authenticate(
        scopeHint: ['email'],
      );

      _currentUser = account;

      final auth = account.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: auth.idToken,
      );

      await _firebaseAuth.signInWithCredential(
        credential,
      );
      final idToken = auth.idToken;
      if (idToken == null) {
        throw const CustomFailure(
          title: 'Google sign-in failed. Please try again.',
        );
      }
      return idToken;
    } on GoogleSignInException catch (_) {
      throw const CustomFailure(
        title: 'Google sign-in failed. Please try again.',
      );
    } catch (_) {
      throw const CustomFailure(
        title: 'Google sign-in failed. Please try again.',
      );
    }
  }
}
