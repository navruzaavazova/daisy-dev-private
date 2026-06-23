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
    final refreshToken = await _localDataSource.readUserTokens();
    if (refreshToken == null) return;

    await _remoteDataSource.logOut(
      LogOutRequestDto(refresh: refreshToken),
    );
  }

  @override
  Future<ProfileInfo?> getRemoteProfileInfo() async {
    final result = await _remoteDataSource.profileInfo();
    final data = result;

    if (data == null) throw Exception('No data found');
    unawaited(
      _localDataSource.saveProfileInfo(
        data,
      ),
    );

    return data.toEntity();
  }

  @override
  ProfileInfo? getLocalProfileInfo() =>
      _localDataSource.getProfileInfo()?.toEntity();
}
