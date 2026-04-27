import 'package:auth/auth.dart';

class SocialAuthRepositoryImpl implements SocialAuthRepository {
  SocialAuthRepositoryImpl({
    required SocialAuthRemoteDataSource remoteDataSource,
    required SocialAuthLocalDataSource localDataSource,
    required GoogleAuthService googleAuthService,
    required AppleAuthService appleAuthService,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource,
        _googleAuthService = googleAuthService,
        _appleAuthService = appleAuthService;

  final SocialAuthRemoteDataSource _remoteDataSource;
  final SocialAuthLocalDataSource _localDataSource;
  final GoogleAuthService _googleAuthService;
  final AppleAuthService _appleAuthService;

  @override
  Future<void> googleAuth(GoogleAuthUseCaseParams params) async {
    final response = await _remoteDataSource.signInWithGoogle(
      GoogleAuthRequestDto(
        idToken: params.idToken,
      ),
    );
    if(response == null) {
      throw Exception('Google sign in failed');
    }
    await _localDataSource.saveUserTokens(response);
  }

  @override
  Future<String?> getGoogleIdToken() => _googleAuthService.getGoogleIdToken();

  @override
  Future<void> appleAuth(AppleAuthUseCaseParams params) async {
    final response = await _remoteDataSource.signInWithApple(
      AppleAuthRequestDto(
        idToken: params.idToken,
        firstName: params.firstName,
      ),
    );
    if(response == null) {
      throw Exception('Apple sign in failed');
    }
    await _localDataSource.saveUserTokens(response);
  }

  @override
  Future<AppleSignInResult> getAppleData() =>
      _appleAuthService.signInWithApple();
}
