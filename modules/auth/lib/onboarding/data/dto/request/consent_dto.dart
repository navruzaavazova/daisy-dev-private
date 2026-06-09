import 'package:freezed_annotation/freezed_annotation.dart';

part 'consent_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ConsentDto {
  const ConsentDto({
    required this.documentSlug,
    required this.documentVersionId,
    required this.accepted,
  });

  factory ConsentDto.fromJson(Map<String, dynamic> json) =>
      _$ConsentDtoFromJson(json);

  final String documentSlug;
  final int documentVersionId;
  final bool accepted;

  Map<String, dynamic> toJson() => _$ConsentDtoToJson(this);
}
