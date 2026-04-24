import 'package:ai_assistant/ai_assistant.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'voice_stats_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class VoiceStatsDto {
  const VoiceStatsDto({
    required this.totalOperations,
    required this.successfulOperations,
    required this.failedOperations,
    required this.operationsByType,
  });
  factory VoiceStatsDto.fromJson(Map<String, dynamic> json) => _$VoiceStatsDtoFromJson(json);

  final int totalOperations;
  final int successfulOperations;
  final int failedOperations;
  final OperationsByTypeDto operationsByType;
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
