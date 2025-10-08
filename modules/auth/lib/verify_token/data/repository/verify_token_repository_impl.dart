import 'package:auth/auth.dart';
import 'package:network/network.dart';

class VerifyTokenRepositoryImpl implements VerifyTokenRepository {
  VerifyTokenRepositoryImpl({
    required VerifyTokenRemoteDataSource remoteDataSource,
    required VerifyTokenLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;
  final VerifyTokenRemoteDataSource _remoteDataSource;
  final VerifyTokenLocalDataSource _localDataSource;

  @override
  Future<void> verifyToken() async {
    final refreshToken = await _localDataSource.readUserTokens();
    if (refreshToken == null) {
      throw CustomFailure(title: 'Refresh token is null');
    }
    await _remoteDataSource.verifyToken(
      VerifyTokenRequestDto(
        token: refreshToken,
      ),
    );
  }
}
