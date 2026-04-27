import 'package:reports/reports.dart';

class ReportRepositoryImpl implements ReportRepository {
  const ReportRepositoryImpl({
    required ReportRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final ReportRemoteDataSource _remoteDataSource;
  @override
  Future<List<ReportModel>?> createReport(
      CreateReportUseCaseParams params) async {
    final result = await _remoteDataSource.createReport(
      CreateReportRequestDto(
        period: params.period.name,
      ),
    );
    if (result == null) {
      throw Exception('No data found');
    }

    final reports = result.map((e) => e.toEntity()).toList();

    return reports;
  }
}
