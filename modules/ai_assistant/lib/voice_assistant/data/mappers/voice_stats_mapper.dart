import 'package:ai_assistant/ai_assistant.dart';

extension VoiceStatsMapper on VoiceStatsResponseDto {
  VoiceStatsModel toEntity() {
    return VoiceStatsModel(
      totalOperations: totalOperations,
      successfulOperations: successfulOperations,
      failedOperations: failedOperations,
      operationsByType: operationsByType.toEntity(),
    );
  }
}
