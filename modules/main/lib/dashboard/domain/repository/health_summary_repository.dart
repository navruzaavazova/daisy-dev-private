import 'package:main/dashboard/domain/models/category_summaries.dart';

/// Today's health metrics plus the seven-day active-day count.
///
/// Note on permissions: the spec asks the state to expose *which* grant is
/// missing. The backend stats feed this reads has no permission concept at all
/// — a metric is absent, not denied — and the native path has only a single
/// all-or-nothing flag (iOS cannot report read status for health data at all).
/// So [HealthSummary.missingPermission] is modelled but can only ever be
/// populated coarsely today.
///
/// TODO(health): populate per-metric permissions once a source can report them.
abstract interface class HealthSummaryRepository {
  Future<HealthSummary> getSummary(DateTime now);
}
