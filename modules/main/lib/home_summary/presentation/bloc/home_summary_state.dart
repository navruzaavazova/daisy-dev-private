import 'package:common_base/common_base.dart';
import 'package:main/home_summary/domain/models/home_summary_result.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';

class HomeSummaryState extends Equatable {
  const HomeSummaryState({
    this.status = Statuses.initial,
    this.snapshot,
    this.result,
    this.isFirstRun = false,
  });

  final Statuses status;

  /// Whether this user has never had anything to summarise. Defaults to false
  /// so every path fails toward the established-user copy: showing "nothing
  /// needs you" to a new user is a small miss, welcoming a long-time user back
  /// to onboarding is not.
  final bool isFirstRun;

  /// The model's phrasing for [snapshot], when it has caught up. Null means
  /// "render deterministically" — which is always a correct, complete render.
  final HomeSummaryResult? result;

  /// The last projection we managed to build — from cache on first frame, then
  /// from the network. Kept across refreshes so a failed re-projection never
  /// blanks content the user is already reading.
  final SummarySnapshot? snapshot;

  HomeSummaryState copyWith({
    Statuses? status,
    SummarySnapshot? snapshot,
    HomeSummaryResult? result,
    bool? isFirstRun,
  }) =>
      HomeSummaryState(
        status: status ?? this.status,
        snapshot: snapshot ?? this.snapshot,
        result: result ?? this.result,
        isFirstRun: isFirstRun ?? this.isFirstRun,
      );

  @override
  List<Object?> get props => [
        status,
        // These are plain models; their hash + timestamp fully characterise
        // them for rebuild purposes.
        snapshot?.contentHash,
        snapshot?.generatedAt,
        result?.sourceHash,
        result?.generatedAt,
        isFirstRun,
      ];
}
