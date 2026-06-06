import 'package:common_base/endpoints.dart';
import 'package:family_relationships/people/data/dto/request/create_connection_request_dto.dart';
import 'package:family_relationships/people/data/dto/request/create_person_request_dto.dart';
import 'package:family_relationships/people/data/dto/response/create_connection_response.dart';
import 'package:family_relationships/people/data/dto/response/create_person_response.dart';
import 'package:family_relationships/people/data/dto/response/people_list_response.dart';
import 'package:network/network.dart';

class PeopleRemoteDataSource {
  const PeopleRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  /// `GET /relationships/people/` — paginated, searchable people directory.
  Future<PeopleListResponse> getPeople({
    String? search,
    String? ordering,
    int? page,
    int? pageSize,
    String? email,
    String? firstName,
    String? lastName,
    String? phone,
    String? source,
  }) async {
    final params = <String, dynamic>{
      if (search != null && search.isNotEmpty) 'search': search,
      if (ordering != null && ordering.isNotEmpty) 'ordering': ordering,
      if (page != null) 'page': page,
      if (pageSize != null) 'page_size': pageSize,
      if (email != null && email.isNotEmpty) 'email': email,
      if (firstName != null && firstName.isNotEmpty) 'first_name': firstName,
      if (lastName != null && lastName.isNotEmpty) 'last_name': lastName,
      if (phone != null && phone.isNotEmpty) 'phone': phone,
      if (source != null && source.isNotEmpty) 'source': source,
    };

    return _apiService.get(
      Endpoints.people,
      params: params,
      parser: ObjectParser(PeopleListResponse.fromJson),
    );
  }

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
