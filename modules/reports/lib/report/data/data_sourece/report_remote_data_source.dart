import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:reports/reports.dart';

class ReportRemoteDataSource {
  const ReportRemoteDataSource({
    required ApiService apiService,
  }) : _apiService = apiService;

  final ApiService _apiService;

  Future<ReportResponseDto> createReport(CreateReportRequestDto request) =>
      _apiService.post(
        Endpoints.createReports,
        body: request.toJson(),
        parser: ObjectParser(
          ReportResponseDto.fromJson,
        ),
      );
}
