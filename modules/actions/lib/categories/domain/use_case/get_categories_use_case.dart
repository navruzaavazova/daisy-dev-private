import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class GetCategoriesUseCase extends UseCase<List<Category>, NoParams> {
  const GetCategoriesUseCase({
    required CategoriesRepository repository,
  }) : _repository = repository;
  final CategoriesRepository _repository;
  @override
  FutureOr<List<Category>> makeRequest(NoParams params) {
    return _repository.getCategories();
  }
}
