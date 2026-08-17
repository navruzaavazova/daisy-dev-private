import 'package:main/dashboard/domain/models/category_summaries.dart';

/// Savings-goal progress for the purple petal.
///
/// Behaviourally identical to what the screen showed before — this interface
/// exists so Finance stops being a raw `ApiService.get` inside a presentation
/// controller and produces the same shape as the other four.
abstract interface class FinanceSummaryRepository {
  Future<FinanceSummary> getSummary(DateTime now);
}
