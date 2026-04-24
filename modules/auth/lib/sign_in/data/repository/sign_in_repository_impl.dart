import 'package:auth/auth.dart';

class SignInRepositoryImpl implements SignInRepository {
  SignInRepositoryImpl({
    required SignInRemoteDataSource remoteDataSource,
    required SignInLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  final SignInRemoteDataSource _remoteDataSource;
  final SignInLocalDataSource _localDataSource;

  @override
  Future<void> signIn(SignInUseCaseParams params) async {
    final response = await _remoteDataSource.signIn(
      SignInRequestDto(
        email: params.email,
        password: params.password,
      ),
    );
    final tokens = response.data;
    if (tokens != null) {
      await _localDataSource.saveUserTokens(tokens);
    } else {
      throw Exception('No tokens found');
    }
  }
}
