import 'package:family_relationships/people/domain/model/relationship_type.dart';

/// Params for adding a member: creates a person, then a connection of [type].
class AddMemberParams {
  const AddMemberParams({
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
