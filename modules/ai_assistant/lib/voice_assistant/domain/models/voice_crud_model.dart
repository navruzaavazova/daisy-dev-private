import 'package:ai_assistant/ai_assistant.dart';

class VoiceCrudModel {
  VoiceCrudModel({
    required this.success,
    required this.detail,
    required this.transcription,
    required this.stats,
  });

  final bool success;
  final String detail;
  final String transcription;
  final VoiceStatsModel stats;
}
