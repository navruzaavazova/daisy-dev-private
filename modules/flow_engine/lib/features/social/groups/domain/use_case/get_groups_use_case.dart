import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/social/groups/domain/models/social_group.dart';
import 'package:flow_engine/features/social/groups/domain/repository/groups_repository.dart';

/// Wraps the repo call in the shared [UseCase] so errors surface as
/// `Result.failure(Failure)` — same contract as [GetConnectionsUseCase].
class GetGroupsUseCase extends UseCase<List<SocialGroup>, NoParams> {
  const GetGroupsUseCase({required GroupsRepository repository})
      : _repository = repository;

  final GroupsRepository _repository;

  @override
  Future<List<SocialGroup>> makeRequest(NoParams params) {
    return _repository.getGroups();
  }
}
