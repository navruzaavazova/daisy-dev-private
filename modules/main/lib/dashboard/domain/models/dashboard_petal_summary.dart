import 'package:main/dashboard/domain/models/dashboard_petal.dart';
import 'package:main/dashboard/domain/models/petal_stat.dart';

/// How a petal's fetch went.
///
/// Each petal carries its own, because they resolve independently — rotation
/// must never wait on the slowest category, and one failing source must not
/// blank the other four.
enum PetalSummaryStatus {
  loading,
  data,

  /// Resolved successfully, with nothing to show.
  empty,

  /// The platform withheld the data. Distinct from [empty]: the user can fix
  /// this one, and the UI will eventually offer to.
  permissionDenied,

  /// The fetch failed. Distinct from [empty]: we could not look, as opposed to
  /// having looked and found nothing.
  error,
}

/// The ring card above the flower.
class PetalOverview {
  const PetalOverview({
    required this.title,
    required this.subtitle,
    this.percent,
  });

  final String title;
  final String subtitle;

  /// 0..100, or null when the category has no defensible number to show. The
  /// ring renders a bare track rather than inventing a zero.
  final double? percent;
}

/// The one shape every petal produces, and the only shape the header consumes.
///
/// This is what makes the header category-agnostic: the widget renders a title,
/// three labelled slots and a ring without knowing which petal is on top. All
/// per-category divergence — including the labels themselves — is resolved
/// before this object exists.
class DashboardPetalSummary {
  const DashboardPetalSummary({
    required this.petal,
    required this.title,
    required this.stats,
    required this.overview,
    this.status = PetalSummaryStatus.data,
  }) : assert(stats.length == 3, 'The summary card has exactly three slots');

  /// A petal that hasn't resolved yet. Shows the category's static chrome with
  /// blank slots, so rotation lands on a laid-out card rather than a gap.
  DashboardPetalSummary.loading({
    required this.petal,
    required this.title,
    required List<String> labels,
    required this.overview,
  })  : assert(labels.length == 3, 'The summary card has exactly three slots'),
        stats = labels.map(PetalStat.empty).toList(growable: false),
        status = PetalSummaryStatus.loading;

  final DashboardPetal petal;

  final String title;

  /// Exactly three, in slot order.
  final List<PetalStat> stats;

  final PetalOverview overview;

  final PetalSummaryStatus status;

  bool get isLoading => status == PetalSummaryStatus.loading;

  DashboardPetalSummary copyWith({
    String? title,
    List<PetalStat>? stats,
    PetalOverview? overview,
    PetalSummaryStatus? status,
  }) =>
      DashboardPetalSummary(
        petal: petal,
        title: title ?? this.title,
        stats: stats ?? this.stats,
        overview: overview ?? this.overview,
        status: status ?? this.status,
      );
}
