import 'package:ai_assistant/ai_assistant.dart';
import 'package:network/network.dart';

class VoiceCrudRepositoryImpl implements VoiceCrudRepository {
  VoiceCrudRepositoryImpl(
      {required VoiceAssistantRemoteDataSource remoteDataSource,
      required VoiceAssistantLocalDataSource localDataSource,
      required AiBridgeService aiBridgeService,
      required AiBackendService aiBackendService})
      : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource,
        _aiBridgeService = aiBridgeService,
        _aiBackendService = aiBackendService;

  // ignore: unused_field — retained for the commented-out legacy rollback path.
  final VoiceAssistantRemoteDataSource _remoteDataSource;
  final VoiceAssistantLocalDataSource _localDataSource;
  final AiBridgeService _aiBridgeService;
  final AiBackendService _aiBackendService;

  @override
  Future<String> sendVoice(AudioPathUseCaseParams audioPath) async {
    // MIGRATION: transcription now goes through the backend bridge
    // (/ai/transcribe) instead of client-side OpenAI.
    final result = await _aiBridgeService.transcribe(audioPath.path);
    return result;
  }

  @override
  Stream<double> getAmplitudeStream() => _localDataSource.getAmplitudeStream();

  @override
  Future<String?> start() => _localDataSource.startRecord();

  @override
  Future<void> stop() => _localDataSource.stopRecord();

  // SPIKE: routed through the backend async job endpoints (text-jobs -> poll
  // jobs/{id}) instead of the deprecated sync /text-crud/. Same return type, so
  // the bloc/UI are untouched. On a failed job we throw so the field's error
  // snackbar surfaces the reason. To roll back, restore the `_remoteDataSource`
  // call below.
  @override
  Future<AiCrudModel> sendText(TextCrudUseCaseParams params) async {
    final AiJobModel job;
    try {
      job = await _aiBackendService.runTextCommand(params.text);
    } on ServerFailure catch (e) {
      // The backend meters AI natively and returns 429 when the free limit is
      // spent (`ai_quota_exceeded`). Surface a clear upgrade message instead of
      // a generic "server error". (Presenting the paywall itself must happen at
      // a layer that can reach it — see AssistantTextField's host wiring.)
      if (e.statusCode == 429) {
        throw const CustomFailure(
          title: "You've reached your free AI limit. "
              'Upgrade to Pro to keep using AI.',
        );
      }
      rethrow;
    }

    // A finished-but-failed job comes back as HTTP 200 with status "failed";
    // throw a Failure (not a raw Exception, which UseCase.convertError would
    // rethrow uncaught) so the field shows the reason.
    if (job.isFailed) {
      throw CustomFailure(title: job.errorMessage ?? 'AI command failed');
    }

    final stats = job.result?.statistics;
    final detail = stats == null
        ? 'Done'
        : 'Done — ${stats.successfulOperations}/${stats.totalOperations} op(s)'
            '${stats.failedOperations > 0 ? ', ${stats.failedOperations} failed' : ''}';

    return AiCrudModel(
      success: job.isFullSuccess,
      detail: detail,
      transcription: job.transcription ?? job.inputText ?? params.text,
    );

    // Legacy sync path (deprecated backend endpoint):
    // final result = await _remoteDataSource.sendText(
    //   TextCrudRequestDto(text: params.text),
    // );
    // final data = result.data;
    // if (data == null) throw Exception('No data found');
    // return data.toEntity();
  }
}
