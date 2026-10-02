import 'package:freezed_annotation/freezed_annotation.dart';

part 'support_request_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SupportRequestDto {
  const SupportRequestDto({
    required this.topic,
    required this.email,
    required this.message,
  });

  factory SupportRequestDto.fromJson(Map<String, dynamic> json) => _$SupportRequestDtoFromJson(json);

  final String topic;
  final String email;
  final String message;

  Map<String, dynamic> toJson() => _$SupportRequestDtoToJson(this);
}
