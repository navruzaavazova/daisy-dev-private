import 'dart:async';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';

class ProfileInfoUseCase extends UseCase<ProfileInfo?, NoParams> {
  const ProfileInfoUseCase({
    required AccountOptionsRepository repository,
  }) : _repository = repository;

  final AccountOptionsRepository _repository;
  @override
  FutureOr<ProfileInfo?> makeRequest(NoParams params) async {
    return _repository.getRemoteProfileInfo();
  }
}
