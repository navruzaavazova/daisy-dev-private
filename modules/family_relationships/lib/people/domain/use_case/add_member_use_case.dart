import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/people/domain/model/add_member_params.dart';
import 'package:family_relationships/people/domain/repository/people_repository.dart';

class AddMemberUseCase extends UseCase<int?, AddMemberParams> {
  const AddMemberUseCase({required PeopleRepository repository})
      : _repository = repository;

  final PeopleRepository _repository;

  @override
  FutureOr<int?> makeRequest(AddMemberParams params) {
    return _repository.addMember(params);
  }
}
