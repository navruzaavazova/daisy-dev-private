import 'package:family_relationships/people/domain/model/add_member_params.dart';
import 'package:family_relationships/people/domain/model/get_people_params.dart';
import 'package:family_relationships/people/domain/model/people_page.dart';

abstract interface class PeopleRepository {
  /// Creates a person, then a connection of the given type. Returns the new
  /// person id (or null if the API omitted it).
  Future<int?> addMember(AddMemberParams params);

  /// Fetches a page of the people directory (searchable, paginated).
  Future<PeoplePage> getPeople(GetPeopleParams params);
}
