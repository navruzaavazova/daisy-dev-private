import 'package:common_base/common_base.dart';

sealed class HomeSummaryEvent extends Equatable {
  const HomeSummaryEvent();

  @override
  List<Object?> get props => const [];
}

/// Re-project the summary from current backend state.
///
/// Safe to dispatch liberally (mount, return-to-screen, any CRUD write) — the
/// bloc coalesces overlapping projections and gates the LLM call separately.
class LoadHomeSummary extends HomeSummaryEvent {
  const LoadHomeSummary({this.firstName, this.force = false});

  /// Only the home screen knows the profile. Self-triggered refreshes (from a
  /// backend write) omit it and reuse the last value the bloc saw.
  final String? firstName;

  /// Set by an explicit user action (pull-to-refresh).
  ///
  /// Bypasses the cost gates — the unchanged-content check and the minimum
  /// interval between generations — because the user asked for new words, not
  /// because the data changed. The in-flight guard still applies: pulling twice
  /// cannot start two OpenAI calls.
  final bool force;

  @override
  List<Object?> get props => [firstName, force];
}
