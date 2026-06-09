import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:tokens/tokens.dart';

abstract class TokenRemoteDataSource {
  Future<UserTokensDto> getNewTokens(String refreshToken);
}

class TokenRemoteDataSourceImpl implements TokenRemoteDataSource {
  const TokenRemoteDataSourceImpl(
      {required Dio dioClient, required TokensStorage tokensStorage})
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
        await _tokensStorage.clear();
        throw InvalidRefreshTokenFailure();
      } else if (statusCode == -1) {
        throw NoConnectionFailure();
      } else {
        throw UnhandledFailure(e, s);
      }
    }
  }
}
