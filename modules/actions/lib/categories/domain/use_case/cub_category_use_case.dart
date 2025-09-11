import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class SubCategoryUseCase extends UseCase<List<SubCategory>, NoParams> {
  const SubCategoryUseCase({
    required CategoriesRepository repository,
  }) : _repository = repository;
  final CategoriesRepository _repository;
  @override
  FutureOr<List<SubCategory>> makeRequest(NoParams params) {
    return _repository.getSubCategories();
  }
}
