import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/people/domain/model/person_detail.dart';
import 'package:family_relationships/people/domain/repository/people_repository.dart';

class GetPersonDetailUseCase extends UseCase<PersonDetail, int> {
  const GetPersonDetailUseCase({required PeopleRepository repository})
      : _repository = repository;

  final PeopleRepository _repository;

  @override
  FutureOr<PersonDetail> makeRequest(int id) {
    return _repository.getPersonDetail(id);
  }
}
