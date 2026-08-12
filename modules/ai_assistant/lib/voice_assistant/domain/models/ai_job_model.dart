/// A backend AI command job (`POST /text-jobs` | `/voice-jobs` -> poll
/// `GET /jobs/{id}`). The backend transcribes, interprets AND executes the
/// command; this model captures what we need to observe the outcome.
///
/// Parsed by hand from the `{success, message, data:{...}}` envelope.
class AiJobModel {
  const AiJobModel({
    required this.id,
    required this.status,
    required this.stage,
    this.inputType,
    this.inputText,
    this.transcription,
    this.errorMessage,
    this.result,
  });

  factory AiJobModel.fromResponseJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? const {};
    return AiJobModel(
      id: (data['id'] ?? data['job_id'] ?? '').toString(),
      status: (data['status'] ?? 'queued').toString(),
      stage: (data['stage'] ?? data['status'] ?? '').toString(),
      inputType: data['input_type'] as String?,
      inputText: data['input_text'] as String?,
      transcription: data['transcription'] as String?,
      errorMessage: data['error_message'] as String?,
      result: data['result'] is Map<String, dynamic>
          ? AiJobResult.fromJson(data['result'] as Map<String, dynamic>)
          : null,
    );
  }

  final String id;

  /// queued | processing | completed | failed — drives polling/control flow.
  final String status;

  /// queued | transcribing | interpreting | executing | completed | failed —
  /// for UI text only.
  final String stage;

  final String? inputType; // text | voice
  final String? inputText;
  final String? transcription;
  final String? errorMessage;
  final AiJobResult? result;

  bool get isQueued => status == 'queued';
  bool get isProcessing => status == 'processing';
  bool get isCompleted => status == 'completed';
  bool get isFailed => status == 'failed';

  /// Stop polling once terminal.
  bool get isTerminal => isCompleted || isFailed;

  /// completed != every op succeeded — the backend can finish a job where some
  /// operations failed. True only when the job finished AND nothing failed.
  bool get isFullSuccess =>
      isCompleted && (result?.statistics?.failedOperations ?? 0) == 0;
}

class AiJobResult {
  const AiJobResult({
    required this.operationsCount,
    required this.results,
    this.statistics,
  });

  factory AiJobResult.fromJson(Map<String, dynamic> json) {
    final rawResults = json['results'] as List? ?? const [];
    return AiJobResult(
      operationsCount:
          (json['operations_count'] as num?)?.toInt() ?? rawResults.length,
      results: rawResults
          .whereType<Map<String, dynamic>>()
          .map(AiJobOperation.fromJson)
          .toList(),
      statistics: json['statistics'] is Map<String, dynamic>
          ? AiJobStatistics.fromJson(json['statistics'] as Map<String, dynamic>)
          : null,
    );
  }

  final int operationsCount;
  final List<AiJobOperation> results;
  final AiJobStatistics? statistics;
}

class AiJobOperation {
  const AiJobOperation({
    required this.name,
    required this.success,
    this.operationIndex,
    this.error,
  });

  factory AiJobOperation.fromJson(Map<String, dynamic> json) => AiJobOperation(
        name: (json['name'] ?? '').toString(),
        success: json['success'] as bool? ?? false,
        operationIndex: (json['operation_index'] as num?)?.toInt(),
        error: json['error']?.toString(),
      );

  final String name;
  final bool success;
  final int? operationIndex;
  final String? error;
}

class AiJobStatistics {
  const AiJobStatistics({
    required this.totalOperations,
    required this.successfulOperations,
    required this.failedOperations,
    required this.successRate,
  });

  factory AiJobStatistics.fromJson(Map<String, dynamic> json) =>
      AiJobStatistics(
        totalOperations: (json['total_operations'] as num?)?.toInt() ?? 0,
        successfulOperations:
            (json['successful_operations'] as num?)?.toInt() ?? 0,
        failedOperations: (json['failed_operations'] as num?)?.toInt() ?? 0,
        successRate: (json['success_rate'] as num?)?.toDouble() ?? 0,
      );

  final int totalOperations;
  final int successfulOperations;
  final int failedOperations;
  final double successRate;
}
