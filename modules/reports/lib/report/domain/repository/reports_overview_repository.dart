import 'package:reports/reports.dart';

abstract interface class ReportsOverviewRepository {
  Future<ReportsOverviewModel> getOverview(ReportsOverviewParams params);
}
