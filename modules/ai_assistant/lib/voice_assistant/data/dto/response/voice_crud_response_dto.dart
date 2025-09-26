import 'package:ai_assistant/ai_assistant.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'voice_crud_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class VoiceCrudResponseDto {
  const VoiceCrudResponseDto({
    required this.success,
    required this.detail,
    required this.transcription,
    required this.stats,
  });
  factory VoiceCrudResponseDto.fromJson(Map<String, dynamic> json) =>
      _$VoiceCrudResponseDtoFromJson(json);

    final bool success;
    final String detail;
    final String transcription;
    final VoiceStatsResponseDto stats;

}
// Example JSON response
// {
//   "success": true,
//   "detail": "Voice log handled successfully.",
//   "transcription": "Create a new task called 'Review project proposal' with high priority",
//   "stats": {
//     "total_operations": 1,
//     "successful_operations": 1,
//     "failed_operations": 0,
//     "operations_by_type": {
//       "create": 1,
//       "update": 0,
//       "delete": 0
//     }
//   }
// }