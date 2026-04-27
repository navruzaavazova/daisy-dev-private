import 'package:ai_assistant/ai_assistant.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'insights_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class InsightsResponse extends BaseResponse<InsightsDto> {
  InsightsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory InsightsResponse.fromJson(Map<String, dynamic> json) =>
      _$InsightsResponseFromJson(json);
}
