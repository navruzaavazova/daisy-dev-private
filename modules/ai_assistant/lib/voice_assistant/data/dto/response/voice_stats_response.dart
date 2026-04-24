import 'package:ai_assistant/ai_assistant.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'voice_stats_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class VoiceStatsResponse extends BaseResponse<VoiceStatsDto> {
  VoiceStatsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory VoiceStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$VoiceStatsResponseFromJson(json);
}
