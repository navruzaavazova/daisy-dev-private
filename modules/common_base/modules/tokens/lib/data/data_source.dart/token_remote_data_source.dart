import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:tokens/tokens.dart';

abstract class TokenRemoteDataSource {
  Future<UserTokensDto> getNewTokens(String refreshToken);

  Future<bool> verifyToken(String token);
}

class TokenRemoteDataSourceImpl implements TokenRemoteDataSource {
  const TokenRemoteDataSourceImpl({required Dio dioClient, required TokensStorage tokensStorage})
      : _dioClient = dioClient,
        _tokensStorage = tokensStorage;

  final Dio _dioClient;
  final TokensStorage _tokensStorage;

  @override
  Future<UserTokensDto> getNewTokens(String refreshToken) async {
    try {
      final response = await _dioClient.post(
        Endpoints.refreshToken,
        data: {
          "refresh": refreshToken,
        },
      );

      final result = UserTokensResponse.fromJson(
        response.data as Map<String, dynamic>,
      );

      final tokens = result.data;
      if (tokens == null) {
        throw InvalidRefreshTokenFailure();
      }

      return tokens;
    } on DioException catch (e, s) {
      final statusCode = e.response?.statusCode ?? -1;

      if (statusCode == 401) {
        // storage здесь НЕ чистим: финальный арбитр разлогина — verifyToken
        // (NetworkErrorHandler дергает его при неудачном refresh).
        throw InvalidRefreshTokenFailure();
      } else if (statusCode == -1) {
        throw NoConnectionFailure();
      } else {
        throw UnhandledFailure(e, s);
      }
    }
  }

  @override
  Future<bool> verifyToken(String token) async {
    // Идёт через «чистый» _dioClient (factory Dio без AuthInterceptor): иначе
    // интерцептор под капотом ротирует refresh, тело запроса рассинхронится со
    // storage, а retry повторит замороженное тело → ложный 401/разлогин.
    try {
      await _dioClient.post(
        Endpoints.verifyToken,
        data: {
          "token": token,
        },
      );
      return true;
    } on DioException catch (e, s) {
      final statusCode = e.response?.statusCode ?? -1;

      // 401 — битый/чужой токен. 400 — уже ротированный (blacklisted) refresh:
      // бэк на SIMPLE_JWT отвечает на него 400 token_not_valid, а не 401.
      // Оба случая — сессия мертва, чистим storage.
      if (statusCode == 400 || statusCode == 401) {
        await _tokensStorage.clear();
        return false;
      } else if (statusCode == -1) {
        throw NoConnectionFailure();
      } else {
        throw UnhandledFailure(e, s);
      }
    }
  }
}
