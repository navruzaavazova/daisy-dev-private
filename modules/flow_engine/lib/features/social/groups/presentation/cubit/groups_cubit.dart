import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/social/groups/domain/models/social_group.dart';
import 'package:flow_engine/features/social/groups/domain/use_case/get_groups_use_case.dart';
import 'package:network/network.dart';

part 'groups_state.dart';

/// Loads the relationship groups shown in the social flow's subcategory step.
/// The list is short, so there's no pagination — a single [load].
class GroupsCubit extends Cubit<GroupsState> {
  GroupsCubit({required GetGroupsUseCase getGroups})
      : _getGroups = getGroups,
        super(const GroupsState());

  final GetGroupsUseCase _getGroups;

  Future<void> load() async {
    emit(state.copyWith(status: Statuses.loading, error: null));
    final result = await _getGroups(NoParams());
    result.fold(
      onFailure: (f) => emit(state.copyWith(status: Statuses.error, error: f)),
      onSuccess: (groups) => emit(
        state.copyWith(status: Statuses.success, groups: groups),
      ),
    );
  }
}
