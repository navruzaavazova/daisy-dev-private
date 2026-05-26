import 'package:common_base/common_base.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:tokens/tokens.dart';

class TokenRepositoryImpl implements TokenRepository {
  const TokenRepositoryImpl({
    required TokensStorage tokenStorage,
    required TokenRemoteDataSource tokenRemoteDataSource,
  })  : _tokensStorage = tokenStorage,
        _tokenRemoteDataSource = tokenRemoteDataSource;

  final TokensStorage _tokensStorage;
  final TokenRemoteDataSource _tokenRemoteDataSource;

  @override
  Future<void> clear() => _tokensStorage.clear();

  @override
  Future<String?> getAccessToken() => _tokensStorage.readAccessToken();

  @override
  Future<String?> getRefreshToken() => _tokensStorage.readRefreshToken();

  @override
  Future<bool> isAccessTokenValid() async {
    final accessToken = await getAccessToken();

    if (accessToken == null) return false;

    return JwtDecoder.isExpired(accessToken);
  }

  @override
  Future<bool> isRefreshTokenValid() async {
    final refreshToken = await getRefreshToken();

    if (refreshToken == null) return false;

    return JwtDecoder.isExpired(refreshToken);
  }

  @override
  Future<void> refreshToken() async {
    final refreshToken = await _tokensStorage.readRefreshToken();

    if (refreshToken == null) {
      throw Exception('Refresh token not found');
    }

    final userTokens = await _tokenRemoteDataSource.getNewTokens(refreshToken);
    await Future.wait([
      saveAccessToken(
        userTokens.access,
      ),
      saveRefreshToken(
        userTokens.refresh,
      ),
    ]);
  }

  @override
  Future<void> saveAccessToken(String value) =>
      _tokensStorage.writeAccessToken(value);

  @override
  Future<void> saveRefreshToken(String value) =>
      _tokensStorage.writeRefreshToken(value);
}
