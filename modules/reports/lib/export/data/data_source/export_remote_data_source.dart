import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:reports/reports.dart';

class ExportRemoteDataSource {
  const ExportRemoteDataSource({
    required ApiService apiService,
  }) : _apiService = apiService;

  final ApiService _apiService;

  Future<ExportResponseDto> exportReports() =>
      _apiService.get(
        Endpoints.reports,
        parser: ObjectParser(
          ExportResponseDto.fromJson,
        ),
      );
}