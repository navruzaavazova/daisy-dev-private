import 'package:flow_engine/features/social/groups/domain/models/social_group.dart';

abstract interface class GroupsRepository {
  /// Fetches the user's relationship groups (id + name only).
  Future<List<SocialGroup>> getGroups();
}
