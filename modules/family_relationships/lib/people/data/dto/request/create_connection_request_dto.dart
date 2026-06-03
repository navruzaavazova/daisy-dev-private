import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_connection_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class CreateConnectionRequestDto {
  const CreateConnectionRequestDto({
    required this.personId,
    required this.type,
    this.notes,
  });

  final int personId;
  final String type;
  final String? notes;

  Map<String, dynamic> toJson() => _$CreateConnectionRequestDtoToJson(this);
}

// Request Body
// {
//   "person_id": 0,
//   "type": "family",
//   "notes": "string"
// }
