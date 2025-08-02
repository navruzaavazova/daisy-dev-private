import 'package:common_base/common_base.dart';

class SplashLocalDataSource {
  const SplashLocalDataSource({
    required TokensStorage tokensStorage,
  }) : _tokensStorage = tokensStorage;

  final TokensStorage _tokensStorage;

  Future<String?> readUserTokens() async {
    return await _tokensStorage.readRefreshToken();
  }
}
