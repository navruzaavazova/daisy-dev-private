import 'dart:io';

import 'package:common_base/common_base.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:network/network.dart';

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
        clientId:
            Platform.isIOS ? Keys.googleAppleClientID : Keys.googleWebClientID,
      );

      _isInitialized = true;
    }
  }

  Future<String?> getGoogleIdToken() async {
    try {
      await _ensureInitialized();
      final account = await _googleSignIn.authenticate(
          scopeHint: ['email', ]);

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
        throw CustomFailure(
          title: 'Didn\'t get Google ID token',
        );
      }
      return idToken;
    } on GoogleSignInException catch (e) {
      throw CustomFailure(
        title: '${e.code.name}: ${e.description}',
      );
    } catch (e) {
      throw CustomFailure(
        title: 'Authorization error: $e',
      );
    }
  }
}
