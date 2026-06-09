part of 'connections_cubit.dart';

/// Immutable state for the contact picker. Hand-rolled (no freezed in
/// flow_engine). [Statuses] comes from common_base and mirrors the bloc
/// conventions used elsewhere (initial/loading/success/error).
class ConnectionsState {
  const ConnectionsState({
    this.status = Statuses.initial,
    this.connections = const [],
    this.error,
    this.page = 1,
    this.hasNext = false,
    this.isLoadingMore = false,
  });

  final Statuses status;
  final List<ConnectionModel> connections;
  final Failure? error;
  final int page;
  final bool hasNext;

  /// True while a pagination request is in flight — keeps the existing list
  /// visible and shows a trailing spinner instead of a full-screen loader.
  final bool isLoadingMore;

  bool get isInitialLoading =>
      status == Statuses.loading && connections.isEmpty;
  bool get isEmpty => status == Statuses.success && connections.isEmpty;
  bool get hasError => status == Statuses.error;

  ConnectionsState copyWith({
    Statuses? status,
    List<ConnectionModel>? connections,
    Failure? error,
    int? page,
    bool? hasNext,
    bool? isLoadingMore,
  }) =>
      ConnectionsState(
        status: status ?? this.status,
        connections: connections ?? this.connections,
        error: error,
        page: page ?? this.page,
        hasNext: hasNext ?? this.hasNext,
        isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      );
}
