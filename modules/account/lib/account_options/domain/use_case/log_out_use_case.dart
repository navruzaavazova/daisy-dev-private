import 'dart:async';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';

class LogOutUseCase extends UseCase<void, NoParams> {
  const LogOutUseCase({
    required  AccountOptionsRepository repository,
  }) : _repository = repository;

  final AccountOptionsRepository _repository;
  @override
  FutureOr<void> makeRequest(NoParams params) async{
    await _repository.logOut();

  }

}
