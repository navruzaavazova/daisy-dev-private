import 'dart:async';

import 'package:account/account.dart';

class AccountOptionsRepositoryImpl implements AccountOptionsRepository {
  const AccountOptionsRepositoryImpl({
    required AccountOptionsLocalDataSource localDataSource,
    required AccountOptionsRemoteDataSource remoteDataSource,
  })  : _localDataSource = localDataSource,
        _remoteDataSource = remoteDataSource;

  final AccountOptionsLocalDataSource _localDataSource;
  final AccountOptionsRemoteDataSource _remoteDataSource;

  @override
  Future<void> logOut() async {
    await _localDataSource.deleteUserTokens();
  }

  @override
  Future<ProfileInfo> getRemoteProfileInfo() async {
    final result = await _remoteDataSource.profileInfo();
    unawaited(
      _localDataSource.saveProfileInfo(
        result.
      ),
    );
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return ProfileInfoDto.fromJson(data).toEntity();
  }

  @override
  ProfileInfo? getLocalProfileInfo() =>
      _localDataSource.getProfileInfo()?.toEntity();
}
