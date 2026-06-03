import 'package:common_base/endpoints.dart';
import 'package:family_relationships/people/data/dto/request/create_connection_request_dto.dart';
import 'package:family_relationships/people/data/dto/request/create_person_request_dto.dart';
import 'package:family_relationships/people/data/dto/response/create_connection_response.dart';
import 'package:family_relationships/people/data/dto/response/create_person_response.dart';
import 'package:network/network.dart';

class PeopleRemoteDataSource {
  const PeopleRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<CreatePersonResponse> createPerson(
    CreatePersonRequestDto request,
  ) async {
    return _apiService.post(
      Endpoints.people,
      body: request.toJson(),
      parser: ObjectParser(CreatePersonResponse.fromJson),
    );
  }

  Future<CreateConnectionResponse> createConnection(
    CreateConnectionRequestDto request,
  ) async {
    return _apiService.post(
      Endpoints.connectionsList,
      body: request.toJson(),
      parser: ObjectParser(CreateConnectionResponse.fromJson),
    );
  }
}
