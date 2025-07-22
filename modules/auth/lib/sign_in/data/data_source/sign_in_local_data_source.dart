import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class SignInLocalDataSource {
  const SignInLocalDataSource({
    required TokensStorage tokensStorage,
  }) : _tokensStorage = tokensStorage;

  final TokensStorage _tokensStorage;

  Future<void> saveUserTokens(UserTokenResponseDto response) async {
    await Future.wait([
      _tokensStorage.writeAccessToken(
        response.access,
      ),
      _tokensStorage.writeRefreshToken(
        response.refresh,
      ),
    ]);
  }
}
