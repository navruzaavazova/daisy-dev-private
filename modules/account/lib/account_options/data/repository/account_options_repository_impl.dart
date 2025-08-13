import 'package:account/account.dart';

class AccountOptionsRepositoryImpl implements AccountOptionsRepository {
  AccountOptionsRepositoryImpl({
    required AccountOptionsRemoteDataSource remoteDataSource,
    required AccountOptionsLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  final AccountOptionsRemoteDataSource _remoteDataSource;
  final AccountOptionsLocalDataSource _localDataSource;

  @override
  Future<void> logOut() async {
    // final readUserTokens = await _localDataSource.readUserTokens();
    // if (readUserTokens != null) {
    //   await _remoteDataSource.logOut(
    //     LogOutRequestDto(
    //       refresh: readUserTokens,
    //     ),
    //   );
    // }
    await _localDataSource.deleteUserTokens();
  }
}
