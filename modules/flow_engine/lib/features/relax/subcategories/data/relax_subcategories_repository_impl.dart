import 'package:flow_engine/features/relax/subcategories/data/relax_subcategories_remote_data_source.dart';
import 'package:flow_engine/features/relax/subcategories/domain/models/relax_subcategory.dart';
import 'package:flow_engine/features/relax/subcategories/domain/repository/relax_subcategories_repository.dart';

class RelaxSubcategoriesRepositoryImpl implements RelaxSubcategoriesRepository {
  const RelaxSubcategoriesRepositoryImpl({
    required RelaxSubcategoriesRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final RelaxSubcategoriesRemoteDataSource _remoteDataSource;

  @override
  Future<List<RelaxSubcategory>> getSubcategories() async {
    final response = await _remoteDataSource.getSubcategories();
    return response.subcategories;
  }
}
