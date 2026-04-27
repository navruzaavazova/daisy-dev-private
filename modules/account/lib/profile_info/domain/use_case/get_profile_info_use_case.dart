import 'dart:async';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';

class GetProfileInfoUseCase extends UseCase<ProfileModel?, NoParams> {
  const GetProfileInfoUseCase({
    required ProfileRepository repository,
  }) : _repository = repository;

  final ProfileRepository _repository;
  @override
  FutureOr<ProfileModel?> makeRequest(NoParams params) async {
    return await _repository.getProfileInfo();
  }
}
