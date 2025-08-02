import 'package:auth/auth.dart';

class SplashRepositoryImpl implements SplashRepository {
  SplashRepositoryImpl({required SplashLocalDataSource splashLocalDataSource})
      : _splashLocalDataSource = splashLocalDataSource;

  final SplashLocalDataSource _splashLocalDataSource;
  @override
  Future<String?> readToken() {
    return _splashLocalDataSource.readUserTokens();
  }
}
