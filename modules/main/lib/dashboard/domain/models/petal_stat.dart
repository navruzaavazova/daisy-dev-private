/// Why a stat slot shows what it shows.
///
/// The value string alone can't carry this: an em dash means "nothing to show"
/// for one reason on Health (never granted) and another on Work (no task
/// carries times), and the UI will eventually want to prompt for the first but
/// not the second.
enum PetalStatState {
  /// A real value.
  data,

  /// Nothing to show. Renders as [PetalStat.emptyValue].
  empty,

  /// A real value, but it describes a deadline already missed.
  overdue,

  /// Withheld because the platform never granted access to the metric.
  permissionDenied,
}

/// One of the three slots on the summary card.
///
/// Labels are data. They differ per category and, on Health, change at runtime
/// with the value they describe — so the widget is handed a string and renders
/// it, rather than owning a table of per-category constants.
class PetalStat {
  const PetalStat({
    required this.label,
    required this.value,
    this.state = PetalStatState.data,
  });

  /// A slot with nothing behind it. Matches the em dash already used on screen.
  const PetalStat.empty(this.label)
      : value = emptyValue,
        state = PetalStatState.empty;

  static const String emptyValue = '—';

  final String label;
  final String value;
  final PetalStatState state;

  /// Set only on [PetalStatState.permissionDenied]: which grant is missing.
  /// Always null here; see [DeniedPetalStat].
  String? get permission => null;

  bool get isEmpty => value == emptyValue;
}

/// A stat withheld for want of a named permission.
///
/// Split from the base class rather than adding a nullable field to it, so the
/// permission name is unreachable in the states where it would be meaningless.
class DeniedPetalStat extends PetalStat {
  const DeniedPetalStat({
    required super.label,
    required this.permissionName,
  }) : super(
          value: PetalStat.emptyValue,
          state: PetalStatState.permissionDenied,
        );

  final String permissionName;

  @override
  String? get permission => permissionName;
}
