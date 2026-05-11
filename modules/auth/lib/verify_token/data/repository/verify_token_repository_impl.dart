import 'package:auth/auth.dart';

class VerifyTokenRepositoryImpl implements VerifyTokenRepository {
  VerifyTokenRepositoryImpl({
    required VerifyTokenRemoteDataSource remoteDataSource,
    required VerifyTokenLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;
  final VerifyTokenRemoteDataSource _remoteDataSource;
  final VerifyTokenLocalDataSource _localDataSource;

  @override
  Future<String> verifyToken() async {
    final refreshToken
    = await _localDataSource.readUserTokens();
    if (refreshToken == null) {
      return '0';
    }
    await _remoteDataSource.verifyToken(
      VerifyTokenRequestDto(
        token: refreshToken,
      ),
    );
    return refreshToken;
  }
}
