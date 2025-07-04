import 'package:common_base/common_base.dart';
import 'package:dio/dio.dart';
import 'package:tokens/tokens.dart';

abstract class TokenRemoteDataSource {
  Future<UserTokensDto> getNewTokens(String refreshToken);
}

class TokenRemoteDataSourceImpl implements TokenRemoteDataSource {
  const TokenRemoteDataSourceImpl({
    required Dio dio,
  }) : _dioClient = dio;

  final Dio _dioClient;

  @override
  Future<UserTokensDto> getNewTokens(String refreshToken) async {
    final response = await _dioClient.post(
      ModuleUrls.refreshToken,
      data: {
        'refresh': refreshToken,
      },
    );

    return UserTokensDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
