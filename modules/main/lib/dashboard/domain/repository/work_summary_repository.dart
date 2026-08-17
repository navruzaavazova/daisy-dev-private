import 'package:main/dashboard/domain/models/category_summaries.dart';

/// Today's and this week's task picture for the Work petal.
abstract interface class WorkSummaryRepository {
  /// [now] is injected rather than read inside, so day-boundary behaviour is
  /// testable and so a rollover recompute can ask for a specific instant.
  Future<WorkSummary> getSummary(DateTime now);
}
