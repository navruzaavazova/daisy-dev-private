part of 'groups_cubit.dart';

/// Immutable state for the groups picker. Hand-rolled (no freezed in
/// flow_engine), mirroring [ConnectionsState].
class GroupsState {
  const GroupsState({
    this.status = Statuses.initial,
    this.groups = const [],
    this.error,
  });

  final Statuses status;
  final List<SocialGroup> groups;
  final Failure? error;

  bool get isLoading =>
      status == Statuses.loading || status == Statuses.initial;
  bool get isEmpty => status == Statuses.success && groups.isEmpty;
  bool get hasError => status == Statuses.error;

  GroupsState copyWith({
    Statuses? status,
    List<SocialGroup>? groups,
    Failure? error,
  }) =>
      GroupsState(
        status: status ?? this.status,
        groups: groups ?? this.groups,
        error: error,
      );
}
