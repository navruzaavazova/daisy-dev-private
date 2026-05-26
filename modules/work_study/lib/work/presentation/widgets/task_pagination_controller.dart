import 'package:flutter/widgets.dart';

/// Reusable infinite-scroll driver for any task list backed by `GetTasksBloc`.
///
/// Encapsulates the genuinely fiddly bits — near-bottom detection, the
/// re-entrancy lock, and listener lifecycle — so screens only supply *what* to
/// load and *whether* there's more. The page cursor itself stays with the
/// screen (it's tied to the query), keeping this controller query-agnostic.
///
/// Usage:
/// ```dart
/// _paginator = TaskPaginationController(
///   onLoadMore: _loadNextPage,
///   canLoadMore: () {
///     final s = context.read<GetTasksBloc>().state;
///     return !s.isLoading && s.hasNext;
///   },
/// );
/// // ...and from the bloc listener, when a request settles:
/// _paginator.release();
/// ```
class TaskPaginationController extends ScrollController {
  TaskPaginationController({
    required this.onLoadMore,
    required this.canLoadMore,
    this.threshold = 200,
  }) {
    addListener(_tick);
  }

  /// Fired once when the user scrolls within [threshold] px of the bottom and
  /// [canLoadMore] is true. Won't fire again until [release] is called.
  final VoidCallback onLoadMore;

  /// Evaluated at scroll time — typically `!state.isLoading && state.hasNext`.
  final bool Function() canLoadMore;

  /// Distance from the bottom edge (px) at which to prefetch.
  final double threshold;

  bool _locked = false;

  void _tick() {
    if (_locked || !hasClients || !canLoadMore()) return;
    if (position.pixels < position.maxScrollExtent - threshold) return;
    _locked = true;
    onLoadMore();
  }

  /// Re-arm the trigger. Call when a fetch settles (success *or* failure) so
  /// the next near-bottom scroll can request another page.
  void release() => _locked = false;

  @override
  void dispose() {
    removeListener(_tick);
    super.dispose();
  }
}
