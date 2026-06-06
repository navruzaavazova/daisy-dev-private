import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/people/domain/model/get_people_params.dart';
import 'package:family_relationships/people/domain/model/people_page.dart';
import 'package:family_relationships/people/domain/repository/people_repository.dart';

class GetPeopleUseCase extends UseCase<PeoplePage, GetPeopleParams> {
  const GetPeopleUseCase({required PeopleRepository repository})
      : _repository = repository;

  final PeopleRepository _repository;

  @override
  FutureOr<PeoplePage> makeRequest(GetPeopleParams params) {
    return _repository.getPeople(params);
  }
}
