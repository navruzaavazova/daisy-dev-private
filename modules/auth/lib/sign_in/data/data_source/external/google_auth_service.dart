// import 'package:google_sign_in/google_sign_in.dart';

// class GoogleAuthService {
//   final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
//   bool _isInitialized = false;
//   GoogleSignInAccount? _currentUser;

//   GoogleSignInAccount? get currentUser => _currentUser;
//   bool get isSignedIn => _currentUser != null;

//   Future<void> _ensureInitialized() async {
//     if (!_isInitialized) {
//       await _googleSignIn.initialize();
//       _isInitialized = true;
//     }
//   }

//   Future<String> getGoogleIdToken() async {
//     await _ensureInitialized();

//     try {
//       final account = await _googleSignIn.authenticate(
//         scopeHint: ['email'],
//       );

//       if (account == null) {
//         throw Exception('Пользователь отменил авторизацию');
//       }

//       _currentUser = account;
//       final auth = account.authentication;

//       final idToken = auth.idToken;
//       if (idToken == null) {
//         throw Exception('ID Token не получен от Google');
//       }

//       return idToken;
//     } on GoogleSignInException catch (e) {
//       throw Exception('${e.code.name}: ${e.description}');
//     } catch (e) {
//       throw Exception('Ошибка авторизации: $e');
//     }
//   }

//   Future<void> googleSignOut() async {
//     await _ensureInitialized();

//     try {
//       await _googleSignIn.signOut();
//       _currentUser = null;
//     } catch (e) {
//       throw Exception(e);
//     }
//   }
// }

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
      await _googleSignIn.initialize();
      _isInitialized = true;
    }
  }

  Future<String> getGoogleIdToken() async {
    try {
      await _ensureInitialized();
      final account = await _googleSignIn.authenticate(scopeHint: ['email']);

      _currentUser = account;

      final auth = account.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: auth.idToken,
      );

      await _firebaseAuth.signInWithCredential(credential);

      final firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser == null) {
        throw UnhandledFailure(
          'Не получены данные пользователя в firebase',
          StackTrace.current,
        );
      }

      final firebaseIdToken = await firebaseUser.getIdToken();
      if (firebaseIdToken == null) {
       throw UnhandledFailure(
          'Не получены id token в firebase',
          StackTrace.current,
        );
      }

      return firebaseIdToken;
    } on GoogleSignInException catch (e) {
      throw Exception('${e.code.name}: ${e.description}');
    } catch (e) {
      throw Exception('Ошибка авторизации: $e');
    }
  }

  Future<void> googleSignOut() async {
    try {
      await _ensureInitialized();
      await _googleSignIn.signOut();
      await _firebaseAuth.signOut();
      _currentUser = null;
    } catch (e) {
      throw Exception('Ошибка при выходе: $e');
    }
  }
}
