import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class SignInLocalDataSource {
  const SignInLocalDataSource({
    required TokensStorage tokensStorage,
  }) : _tokensStorage = tokensStorage;

  final TokensStorage _tokensStorage;

  Future<void> saveUserTokens(UserTokenDto tokens) async {
    await Future.wait([
      _tokensStorage.writeAccessToken(
        tokens.access,
      ),
      _tokensStorage.writeRefreshToken(
        tokens.refresh,
      ),
    ]);
  }
}
