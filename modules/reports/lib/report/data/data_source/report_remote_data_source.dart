import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:reports/reports.dart';

class ReportRemoteDataSource {
  const ReportRemoteDataSource({
    required ApiService apiService,
  }) : _apiService = apiService;

  final ApiService _apiService;

  Future<List<ReportDto>?> createReport(CreateReportRequestDto request) async{
      final result = await _apiService.post<ReportResponse>(
        Endpoints.reportsLegacy,
        body: request.toJson(),
        parser: ObjectParser(
          ReportResponse.fromJson,
        ),
      );
      return result.data;
  }
}
