import 'package:ai_assistant/ai_assistant.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'ai_insights_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class AiInsightsResponse extends BaseResponse<AiInsightsDto> {
  AiInsightsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory AiInsightsResponse.fromJson(Map<String, dynamic> json) =>
      _$AiInsightsResponseFromJson(json);
}
