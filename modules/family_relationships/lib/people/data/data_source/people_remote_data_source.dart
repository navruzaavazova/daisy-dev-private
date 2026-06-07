import 'package:common_base/endpoints.dart';
import 'package:family_relationships/people/data/dto/request/create_connection_request_dto.dart';
import 'package:family_relationships/people/data/dto/request/create_person_request_dto.dart';
import 'package:family_relationships/people/data/dto/response/create_connection_response.dart';
import 'package:family_relationships/people/data/dto/response/create_person_response.dart';
import 'package:family_relationships/people/data/dto/response/people_list_response.dart';
import 'package:family_relationships/people/data/dto/response/person_detail_response.dart';
import 'package:family_relationships/people/data/dto/response/person_interactions_response.dart';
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

  /// `GET /relationships/people/{id}/` — a single person with details +
  /// recent interactions.
  Future<PersonDetailResponse> getPersonDetail(int id) async {
    return _apiService.get(
      '${Endpoints.people}$id/',
      parser: ObjectParser(PersonDetailResponse.fromJson),
    );
  }

  /// `GET /relationships/interactions/` — interactions, filtered to a [person].
  Future<PersonInteractionsResponse> getPersonInteractions({
    required int person,
    int? pageSize,
    String? ordering,
  }) async {
    final params = <String, dynamic>{
      'person': person,
      if (pageSize != null) 'page_size': pageSize,
      if (ordering != null && ordering.isNotEmpty) 'ordering': ordering,
    };

    return _apiService.get(
      Endpoints.relationshipInteractions,
      params: params,
      parser: ObjectParser(PersonInteractionsResponse.fromJson),
    );
  }

  /// `POST /relationships/people/` (multipart/form-data) — creates a person,
  /// uploading the chosen avatar image as a binary file part when present.
  Future<CreatePersonResponse> createPerson(
    CreatePersonRequestDto request,
  ) async {
    final formData = FormData.fromMap(request.toFields());
    final avatarPath = request.avatarPath;
    if (avatarPath != null && avatarPath.isNotEmpty) {
      formData.files.add(
        MapEntry('avatar', await MultipartFile.fromFile(avatarPath)),
      );
    }

    return _apiService.postObject(
      Endpoints.people,
      body: formData,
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

  /// `POST /relationships/groups/{id}/members/add/` — adds an existing person
  /// (by [personId]) to the group [groupId].
  Future<void> addGroupMember({
    required int groupId,
    required int personId,
  }) async {
    await _apiService.post<dynamic>(
      '${Endpoints.groups}$groupId/members/add/',
      body: {'person_id': personId},
    );
  }
}
