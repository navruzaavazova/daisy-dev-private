import 'package:common_base/common_base.dart';

class AccountOptionsLocalDataSource {
  const AccountOptionsLocalDataSource({
    required TokensStorage tokensStorage,
  }) : _tokensStorage = tokensStorage;

  final TokensStorage _tokensStorage;

  Future<void> deleteUserTokens() async {
    await _tokensStorage.clear();
  }

  Future<String?> readUserTokens() async {
    final token = await _tokensStorage.readRefreshToken();

    return token;
  }
}
