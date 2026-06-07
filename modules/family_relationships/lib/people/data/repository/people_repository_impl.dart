import 'package:family_relationships/people/data/data_source/people_remote_data_source.dart';
import 'package:family_relationships/people/data/dto/request/create_person_request_dto.dart';
import 'package:family_relationships/people/data/dto/response/person_dto.dart';
import 'package:family_relationships/people/domain/model/add_member_params.dart';
import 'package:family_relationships/people/domain/model/get_people_params.dart';
import 'package:family_relationships/people/domain/model/people_page.dart';
import 'package:family_relationships/people/data/dto/response/person_interactions_response.dart';
import 'package:family_relationships/people/domain/model/person.dart';
import 'package:family_relationships/people/domain/model/person_detail.dart';
import 'package:family_relationships/people/domain/model/person_interaction.dart';
import 'package:family_relationships/people/domain/repository/people_repository.dart';

class PeopleRepositoryImpl implements PeopleRepository {
  const PeopleRepositoryImpl({required PeopleRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final PeopleRemoteDataSource _remoteDataSource;

  @override
  Future<PeoplePage> getPeople(GetPeopleParams params) async {
    final response = await _remoteDataSource.getPeople(
      search: params.search,
      ordering: params.ordering,
      page: params.page,
      pageSize: params.pageSize,
    );

    return PeoplePage(
      count: response.count,
      hasNext: response.hasNext,
      results: response.results.map(_toDomain).toList(),
    );
  }

  Person _toDomain(PersonDto dto) => Person(
        id: dto.id,
        displayName: dto.name,
        email: dto.email,
        phone: dto.phone,
        avatarUrl: dto.avatar,
        source: dto.source,
        metrics: dto.metrics,
      );

  @override
  Future<PersonDetail> getPersonDetail(int id) async {
    final response = await _remoteDataSource.getPersonDetail(id);
    final dto = response.person;
    if (dto == null) throw Exception('No person returned for id $id');

    return PersonDetail(
      id: dto.id,
      displayName: dto.name,
      email: dto.email,
      phone: dto.phone,
      avatarUrl: dto.avatar,
      birthday: dto.birthday,
      location: dto.location,
      notes: dto.notes,
      recentInteractions: response.recentInteractions,
    );
  }

  @override
  Future<List<PersonInteraction>> getPersonInteractions(
    int personId, {
    int limit = 3,
  }) async {
    final response = await _remoteDataSource.getPersonInteractions(
      person: personId,
      pageSize: limit,
      ordering: '-occurred_at',
    );
    return response.results.take(limit).map(_toInteraction).toList();
  }

  PersonInteraction _toInteraction(PersonInteractionItemDto dto) {
    final dateTime =
        dto.occurredAt == null ? null : DateTime.tryParse(dto.occurredAt!);
    final upcoming = dateTime != null && dateTime.isAfter(DateTime.now());

    return PersonInteraction(
      id: dto.id,
      title: dto.title ?? dto.typeDisplay ?? _titleForType(dto.type),
      type: dto.type,
      dateTime: dateTime,
      location: dto.location,
      note: dto.description,
      isUpcoming: upcoming,
    );
  }

  String _titleForType(String? type) {
    switch (type?.toLowerCase()) {
      case 'meetup':
        return 'Meet-up';
      case 'call':
        return 'Call';
      case 'note':
        return 'Note';
      case 'message':
        return 'Message';
      case 'email':
        return 'Email';
      default:
        return 'Interaction';
    }
  }

  @override
  Future<int?> addMember(AddMemberParams params) async {
    // 1) Create the person.
    final personResponse = await _remoteDataSource.createPerson(
      CreatePersonRequestDto(
        firstName: params.firstName,
        lastName: params.lastName,
        email: params.email,
        phone: params.phone,
        avatarPath: params.avatarPath,
        birthday: params.birthday,
        location: params.location,
        notes: params.notes,
      ),
    );

    final personId = personResponse.data?.id;
    if (personId == null) throw Exception('No person id returned');

    // 2) Add the person to the group.
    await _remoteDataSource.addGroupMember(
      groupId: params.groupId,
      personId: personId,
    );

    return personId;
  }
}
