import 'package:family_relationships/people/domain/model/add_member_params.dart';
import 'package:family_relationships/people/domain/model/get_people_params.dart';
import 'package:family_relationships/people/domain/model/people_page.dart';
import 'package:family_relationships/people/domain/model/person_detail.dart';
import 'package:family_relationships/people/domain/model/person_interaction.dart';

abstract interface class PeopleRepository {
  /// Creates a person, then a connection of the given type. Returns the new
  /// person id (or null if the API omitted it).
  Future<int?> addMember(AddMemberParams params);

  /// Fetches a page of the people directory (searchable, paginated).
  Future<PeoplePage> getPeople(GetPeopleParams params);

  /// Fetches a single person's full profile + recent interactions.
  Future<PersonDetail> getPersonDetail(int id);

  /// Fetches the most recent interactions for a person (newest first).
  Future<List<PersonInteraction>> getPersonInteractions(
    int personId, {
    int limit = 3,
  });
}
