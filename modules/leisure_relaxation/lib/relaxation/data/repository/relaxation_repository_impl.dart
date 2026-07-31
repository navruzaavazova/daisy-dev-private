import 'package:leisure_relaxation/leisure_relaxation.dart';

class RelaxationRepositoryImpl implements RelaxationRepository {
  const RelaxationRepositoryImpl({
    required RelaxationRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final RelaxationRemoteDataSource _remoteDataSource;

  @override
  Future<RelaxationDashboardModel> getDashboard(
    RelaxationDashboardQueryModel query,
  ) async {
    final result = await _remoteDataSource.getDashboard(query.date);
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<RelaxationSessionsListModel> getSessions(
    RelaxationSessionsQueryModel query,
  ) async {
    final result = await _remoteDataSource.getSessions(
      RelaxationSessionsQueryDto(
        kind: query.kind?.apiValue,
        page: query.page,
        pageSize: query.pageSize,
        dateFrom: query.dateFrom,
        dateTo: query.dateTo,
        search: query.search,
        ordering: query.ordering,
      ),
    );
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<RelaxationSessionModel> patchSession(
    PatchRelaxationSessionParams params,
  ) async {
    final result = await _remoteDataSource.patchSession(
      id: params.id,
      request: PatchRelaxationSessionDto(
        title: params.title,
        description: params.description,
        kind: params.kind?.apiValue,
        // Бэк ждёт ISO 8601 в UTC — иначе он трактует время как наивное.
        startTime: params.startTime?.toUtc(),
        endTime: params.endTime?.toUtc(),
      ),
    );
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }
}
