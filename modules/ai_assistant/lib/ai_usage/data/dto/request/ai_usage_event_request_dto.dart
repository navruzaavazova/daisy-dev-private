import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_usage_event_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  createFactory: false,
)
class AiUsageEventRequestDto {
  const AiUsageEventRequestDto({
    required this.eventId,
    required this.category,
    required this.occurredAt,
  });

  final String eventId;
  final String category;
  final DateTime occurredAt;

  Map<String, dynamic> toJson() => _$AiUsageEventRequestDtoToJson(this);
}
