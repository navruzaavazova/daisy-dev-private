import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/relax/subcategories/domain/models/relax_subcategory.dart';
import 'package:flow_engine/features/relax/subcategories/domain/repository/relax_subcategories_repository.dart';

/// Wraps the repo call in the shared [UseCase] so errors surface as
/// `Result.failure(Failure)` — same contract as [GetGroupsUseCase].
class GetRelaxSubcategoriesUseCase extends UseCase<List<RelaxSubcategory>, NoParams> {
  const GetRelaxSubcategoriesUseCase({
    required RelaxSubcategoriesRepository repository,
  }) : _repository = repository;

  final RelaxSubcategoriesRepository _repository;

  @override
  Future<List<RelaxSubcategory>> makeRequest(NoParams params) {
    return _repository.getSubcategories();
  }
}
