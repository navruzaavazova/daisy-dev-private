import 'package:ai_assistant/ai_assistant.dart';
import 'package:ai_assistant/voice_assistant/data/mappers/voice_stats_mapper.dart';

extension VoiceCrudMapper on VoiceCrudResponseDto {
  VoiceCrudModel toEntity() {
    return VoiceCrudModel(
      success: success,
      detail: detail,
      transcription: transcription,
      stats: stats.toEntity(),
    );
  }
}
