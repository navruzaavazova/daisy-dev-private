import 'package:ai_assistant/ai_assistant.dart';

extension AiCrudMapper on AiCrudResponseDto {
  AiCrudModel toEntity() {
    return AiCrudModel(
      success: success,
      detail: detail,
      transcription: transcription,
    );
  }
}
