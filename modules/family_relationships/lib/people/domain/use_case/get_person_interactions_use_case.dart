import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/people/domain/model/person_interaction.dart';
import 'package:family_relationships/people/domain/repository/people_repository.dart';

class GetPersonInteractionsUseCase
    extends UseCase<List<PersonInteraction>, int> {
  const GetPersonInteractionsUseCase({required PeopleRepository repository})
      : _repository = repository;

  final PeopleRepository _repository;

  @override
  FutureOr<List<PersonInteraction>> makeRequest(int personId) {
    return _repository.getPersonInteractions(personId);
  }
}
