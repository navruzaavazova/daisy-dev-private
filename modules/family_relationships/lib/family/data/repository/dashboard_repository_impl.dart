import 'package:family_relationships/family/data/data_source/dashboard_remote_data_source.dart';
import 'package:family_relationships/family/domain/models/dashboard_data.dart';
import 'package:family_relationships/family/domain/repository/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  const DashboardRepositoryImpl({
    required DashboardRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final DashboardRemoteDataSource _remoteDataSource;

  @override
  Future<DashboardData> getDashboard({
    required DateTime startTime,
    required DateTime endTime,
  }) async {
    final response = await _remoteDataSource.getDashboard(
      startTime: startTime.toIso8601String(),
      endTime: endTime.toIso8601String(),
    );
    return response.data;
  }
}
