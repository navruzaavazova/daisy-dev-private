import 'dart:async';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';

class GetCachedProfileUseCase extends UseCase<ProfileModel?, NoParams> {
  const GetCachedProfileUseCase({
    required ProfileRepository repository,
  }) : _repository = repository;

  final ProfileRepository _repository;

  @override
  FutureOr<ProfileModel?> makeRequest(NoParams params) {
    return _repository.getCachedProfile();
  }
}
