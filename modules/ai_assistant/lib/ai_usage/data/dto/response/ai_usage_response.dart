import 'package:ai_assistant/ai_assistant.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'ai_usage_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class AiUsageResponse extends BaseResponse<AiUsageDto> {
  AiUsageResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory AiUsageResponse.fromJson(Map<String, dynamic> json) =>
      _$AiUsageResponseFromJson(json);
}
