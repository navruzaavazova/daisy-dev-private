import 'package:flow_engine/features/social/groups/data/groups_remote_data_source.dart';
import 'package:flow_engine/features/social/groups/domain/models/social_group.dart';
import 'package:flow_engine/features/social/groups/domain/repository/groups_repository.dart';

class GroupsRepositoryImpl implements GroupsRepository {
  const GroupsRepositoryImpl({required GroupsRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final GroupsRemoteDataSource _remoteDataSource;

  @override
  Future<List<SocialGroup>> getGroups() async {
    final response = await _remoteDataSource.getGroups();
    return response.groups;
  }
}
