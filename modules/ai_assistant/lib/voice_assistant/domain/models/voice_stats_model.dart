import 'package:ai_assistant/ai_assistant.dart';

class VoiceStatsModel {
  VoiceStatsModel({
    required this.totalOperations,
    required this.successfulOperations,
    required this.failedOperations,
    required this.operationsByType,
  });

  final int totalOperations;
  final int successfulOperations;
  final int failedOperations;
  final OperationsByTypeModel operationsByType;
}
