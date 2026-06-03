import 'package:family_relationships/people/data/data_source/people_remote_data_source.dart';
import 'package:family_relationships/people/data/dto/request/create_connection_request_dto.dart';
import 'package:family_relationships/people/data/dto/request/create_person_request_dto.dart';
import 'package:family_relationships/people/domain/model/add_member_params.dart';
import 'package:family_relationships/people/domain/repository/people_repository.dart';

class PeopleRepositoryImpl implements PeopleRepository {
  const PeopleRepositoryImpl({required PeopleRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final PeopleRemoteDataSource _remoteDataSource;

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
