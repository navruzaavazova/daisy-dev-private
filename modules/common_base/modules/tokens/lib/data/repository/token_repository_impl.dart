import 'package:common_base/common_base.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:network/network.dart';
import 'package:tokens/tokens.dart';

class TokenRepositoryImpl implements TokenRepository {
  TokenRepositoryImpl({
    required TokensStorage tokenStorage,
    required TokenRemoteDataSource tokenRemoteDataSource,
  })  : _tokensStorage = tokenStorage,
        _tokenRemoteDataSource = tokenRemoteDataSource;

  final TokensStorage _tokensStorage;
  final TokenRemoteDataSource _tokenRemoteDataSource;

  /// Текущий refresh «в полёте» (single-flight): параллельные вызовы ждут его
  /// вместо запуска нового запроса.
  Future<void>? _refreshFuture;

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
  Future<void> refreshToken() {
    // single-flight: пока refresh выполняется, параллельные вызовы ждут один и
    // тот же Future. Иначе при ротации refresh-токенов на бэке второй
    // параллельный запрос отправит уже использованный токен, получит
    // token_not_valid, и его обработчик очистит хранилище.
    return _refreshFuture ??= _performRefresh().whenComplete(() {
      _refreshFuture = null;
    });
  }

  @override
  Future<bool> verifyToken() async {
    final refreshToken = await _tokensStorage.readRefreshToken();

    if (refreshToken == null || refreshToken.isEmpty) return false;

    return _tokenRemoteDataSource.verifyToken(refreshToken);
  }

  Future<void> _performRefresh() async {
    final refreshToken = await _tokensStorage.readRefreshToken();

    if (refreshToken == null) {
      throw const InvalidRefreshTokenFailure();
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
