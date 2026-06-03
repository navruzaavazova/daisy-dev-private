part of 'create_person_bloc.dart';

@immutable
abstract class CreatePersonEvent {
  const CreatePersonEvent();
}

class SubmitCreatePersonEvent extends CreatePersonEvent {
  const SubmitCreatePersonEvent({
    required this.name,
    required this.type,
    this.email,
    this.phone,
    this.avatar,
    this.notes,
  });

  final String name;
  final RelationshipType type;
  final String? email;
  final String? phone;
  final String? avatar;
  final String? notes;
}
