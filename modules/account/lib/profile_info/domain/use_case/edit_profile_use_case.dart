import 'dart:async';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';

class EditProfileUseCase
    extends UseCase<ProfileModel?, ProfileModelUseCaseParams> {
  const EditProfileUseCase({
    required ProfileRepository repository,
  }) : _repository = repository;

  final ProfileRepository _repository;
  @override
  FutureOr<ProfileModel?> makeRequest(ProfileModelUseCaseParams params) async {
    return await _repository.editProfile(
      params,
    );
  }
}
