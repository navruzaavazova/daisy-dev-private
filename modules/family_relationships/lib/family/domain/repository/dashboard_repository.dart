import 'package:family_relationships/family/domain/models/dashboard_data.dart';

abstract interface class DashboardRepository {
  /// Loads the family dashboard for the `[startTime, endTime)` range.
  Future<DashboardData> getDashboard({
    required DateTime startTime,
    required DateTime endTime,
  });
}
