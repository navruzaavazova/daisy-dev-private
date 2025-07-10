import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  bool _isInitialized = false;
  GoogleSignInAccount? _currentUser;

  GoogleSignInAccount? get currentUser => _currentUser;
  bool get isSignedIn => _currentUser != null;

  Future<void> _ensureInitialized() async {
    if (!_isInitialized) {
      await _googleSignIn.initialize();
      _isInitialized = true;
    }
  }

  Future<String> getGoogleIdToken() async {
    await _ensureInitialized();

    try {
      final account = await _googleSignIn.authenticate(
        scopeHint: ['email'],
      );

      if (account == null) {
        throw Exception('Пользователь отменил авторизацию');
      }

      _currentUser = account;
      final auth = account.authentication;

      final idToken = auth.idToken;
      if (idToken == null) {
        throw Exception('ID Token не получен от Google');
      }

      return idToken;
    } on GoogleSignInException catch (e) {
      throw Exception('${e.code.name}: ${e.description}');
    } catch (e) {
      throw Exception('Ошибка авторизации: $e');
    }
  }

  Future<void> googleSignOut() async {
    await _ensureInitialized();

    try {
      await _googleSignIn.signOut();
      _currentUser = null;
    } catch (e) {
      throw Exception(e);
    }
  }
}
