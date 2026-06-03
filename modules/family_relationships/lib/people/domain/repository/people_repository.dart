import 'package:family_relationships/people/domain/model/add_member_params.dart';

abstract interface class PeopleRepository {
  /// Creates a person, then a connection of the given type. Returns the new
  /// person id (or null if the API omitted it).
  Future<int?> addMember(AddMemberParams params);
}
