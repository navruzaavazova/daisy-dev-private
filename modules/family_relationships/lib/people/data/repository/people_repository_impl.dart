import 'package:family_relationships/people/data/data_source/people_remote_data_source.dart';
import 'package:family_relationships/people/data/dto/request/create_connection_request_dto.dart';
import 'package:family_relationships/people/data/dto/request/create_person_request_dto.dart';
import 'package:family_relationships/people/data/dto/response/person_dto.dart';
import 'package:family_relationships/people/domain/model/add_member_params.dart';
import 'package:family_relationships/people/domain/model/get_people_params.dart';
import 'package:family_relationships/people/domain/model/people_page.dart';
import 'package:family_relationships/people/domain/model/person.dart';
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
  Future<int?> addMember(AddMemberParams params) async {
    // 1) Create the person.
    final personResponse = await _remoteDataSource.createPerson(
      CreatePersonRequestDto(
        name: params.name,
        email: params.email,
        phone: params.phone,
        avatar: params.avatar,
      ),
    );

    final personId = personResponse.data?.id;
    if (personId == null) throw Exception('No person id returned');

    // 2) Link the person to the chosen category via a connection.
    await _remoteDataSource.createConnection(
      CreateConnectionRequestDto(
        personId: personId,
        type: params.type.apiType,
        notes: params.notes,
      ),
    );

    return personId;
  }
}
