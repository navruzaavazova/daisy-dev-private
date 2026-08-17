import 'package:main/dashboard/domain/models/category_summaries.dart';

/// Today's productive/leisure split for the blue petal.
///
/// The classification rule is the one the leisure screen already uses:
/// active relaxation is productive time; passive and hobby are leisure.
/// See `TimesModel` and `LeisureScreen`.
abstract interface class RelaxationSummaryRepository {
  Future<RelaxationSummary> getSummary(DateTime now);
}
