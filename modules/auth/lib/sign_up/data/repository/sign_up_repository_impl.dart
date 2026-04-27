import 'package:auth/auth.dart';

class SignUpRepositoryImpl implements SignUpRepository {
  const SignUpRepositoryImpl(
      {required SignUpRemoteDataSource remoteDataSource,
      required SignUpLocalDataSource localDataSource})
      : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  final SignUpRemoteDataSource _remoteDataSource;
  final SignUpLocalDataSource _localDataSource;
  @override
  Future<void> signUp(SignUpUseCaseParams params) async {
    final response = await _remoteDataSource.signUp(
      SignUpRequestDto(
        firstName: params.firstName,
        email: params.email,
        password: params.password,
        confirmPassword: params.confirmPassword,
      ),
    );
    if(response == null) {
      throw Exception('Sign up failed');
    }
    await _localDataSource.saveUserData(response);
  }
}
