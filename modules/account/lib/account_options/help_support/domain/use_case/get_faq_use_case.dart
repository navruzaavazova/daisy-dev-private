import 'dart:async';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';

class GetFaqUseCase extends UseCase<List<FaqItemModel>, NoParams> {
  const GetFaqUseCase({
    required HelpSupportRepository repository,
  }) : _repository = repository;

  final HelpSupportRepository _repository;

  @override
  FutureOr<List<FaqItemModel>> makeRequest(NoParams params) => _repository.getFaq();
}
