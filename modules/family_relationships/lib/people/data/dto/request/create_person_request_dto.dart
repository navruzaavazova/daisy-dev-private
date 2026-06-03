import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_person_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class CreatePersonRequestDto {
  const CreatePersonRequestDto({
    required this.name,
    this.email,
    this.phone,
    this.avatar,
  });

  final String name;
  final String? email;
  final String? phone;
  final String? avatar;

  Map<String, dynamic> toJson() => _$CreatePersonRequestDtoToJson(this);
}

// Request Body
// {
//   "name": "string",
//   "email": "user@example.com",
//   "phone": "string",
//   "avatar": "string"
// }
