import 'package:auth/auth.dart';
import 'package:auth/sign_in/data/dto/request/google_auth_request_dto.dart';

class SignInRepositoryImpl implements SignInRepository {
  SignInRepositoryImpl({
    required SignInRemoteDataSource remoteDataSource,
    required SignInLocalDataSource localDataSource,
    required GoogleAuthService googleAuthService,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource,
        _googleAuthService = googleAuthService;

  final SignInRemoteDataSource _remoteDataSource;
  final SignInLocalDataSource _localDataSource;
  final GoogleAuthService _googleAuthService;

  @override
  Future<void> signIn(SignInUseCaseParams params) async {
    final response = await _remoteDataSource.signIn(
      SignInRequestDto(
        email: params.email,
        password: params.password,
      ),
    );
    await _localDataSource.saveUserTokens(response);
  }

  @override
  Future<void> googleAuth(GoogleAuthUseCaseParams params) async {
    final response = await _remoteDataSource.signInWithGoogle(
      GoogleAuthRequestDto(idToken: params.idToken),
    );
    await _localDataSource.saveUserTokens(response);
  }

  @override
  Future<String?> getGoogleIdToken() => _googleAuthService.getGoogleIdToken();
}
