part of 'create_person_bloc.dart';

@immutable
abstract class CreatePersonEvent {
  const CreatePersonEvent();
}

class SubmitCreatePersonEvent extends CreatePersonEvent {
  const SubmitCreatePersonEvent({
    required this.groupId,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
    this.avatarPath,
    this.birthday,
    this.location,
    this.notes,
  });

  final int groupId;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phone;
  final String? avatarPath;
  final String? birthday;
  final String? location;
  final String? notes;
}
