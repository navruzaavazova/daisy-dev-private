import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/foundation.dart';
import 'package:network/network.dart';

/// Client for the backend's async AI-command endpoints (the guide's
/// `text-jobs` / `voice-jobs` + `jobs/{id}` model). Submits a command, then
/// polls the shared status endpoint until the job is terminal.
///
/// This is a spike to evaluate whether the backend can replace the direct
/// OpenAI calls. It is deliberately verbose (debugPrint) so the whole job
/// lifecycle is visible in the console while testing his side.
class AiBackendService {
  const AiBackendService({
    required ApiService apiService,
    required MutationSignal mutationSignal,
    Duration pollInterval = const Duration(seconds: 1),
    int maxPolls = 90,
  })  : _api = apiService,
        _mutationSignal = mutationSignal,
        _pollInterval = pollInterval,
        _maxPolls = maxPolls;

  final ApiService _api;
  final MutationSignal _mutationSignal;
  final Duration _pollInterval;
  final int _maxPolls;

  /// `POST /text-jobs/` -> `202` + job. Returns the freshly-queued job.
  Future<AiJobModel> submitTextJob(String text) async {
    _log('POST ${Endpoints.aiTextJobs} text="$text"');
    final job = await _api.post<AiJobModel>(
      Endpoints.aiTextJobs,
      body: {'text': text},
      parser: ObjectParser(AiJobModel.fromResponseJson),
    );
    _log('accepted job=${job.id} status=${job.status} stage=${job.stage}');
    return job;
  }

  /// `POST /voice-jobs/` (multipart + Idempotency-Key) -> `202`/`200` + job.
  /// Included for parity with his API; the text-field spike doesn't wire it yet.
  Future<AiJobModel> submitVoiceJob({
    required String audioPath,
    required String idempotencyKey,
  }) async {
    final form = FormData.fromMap({
      'audio': await MultipartFile.fromFile(audioPath),
    });
    _log('POST ${Endpoints.aiVoiceJobs} idem=$idempotencyKey');
    final job = await _api.postObject<AiJobModel>(
      Endpoints.aiVoiceJobs,
      body: form,
      options: Options(headers: {'Idempotency-Key': idempotencyKey}),
      parser: ObjectParser(AiJobModel.fromResponseJson),
    );
    _log('accepted job=${job.id} status=${job.status} stage=${job.stage}');
    return job;
  }

  /// `GET /jobs/{id}/` — side-effect free, safe to retry.
  Future<AiJobModel> getJob(String jobId) => _api.get<AiJobModel>(
        '${Endpoints.aiJobs}$jobId/',
        parser: ObjectParser(AiJobModel.fromResponseJson),
      );

  /// Submit a text command, then poll until it completes/fails (or times out).
  Future<AiJobModel> runTextCommand(String text) async {
    final submitted = await submitTextJob(text);
    return _pollUntilDone(submitted.id);
  }

  Future<AiJobModel> _pollUntilDone(String jobId) async {
    for (var attempt = 1; attempt <= _maxPolls; attempt++) {
      final job = await getJob(jobId);
      _log('poll #$attempt job=$jobId status=${job.status} '
          'stage=${job.stage}');
      if (job.isTerminal) {
        final stats = job.result?.statistics;
        _log('DONE job=$jobId status=${job.status} '
            'ops=${stats?.totalOperations ?? 0} '
            'ok=${stats?.successfulOperations ?? 0} '
            'failed=${stats?.failedOperations ?? 0} '
            'transcription="${job.transcription ?? ''}" '
            'error="${job.errorMessage ?? ''}"');
        // The backend (not our Dio) performed the writes, so the mutation
        // interceptor can't see them. Announce on completion so screens that
        // listen to MutationSignal (e.g. the home summary) refetch — fired here,
        // not on the 202, because the data doesn't exist until the job is done.
        if (job.isCompleted) _notifyMutations(job);
        return job;
      }
      await Future<void>.delayed(_pollInterval);
    }
    throw Exception(
      'AI job $jobId did not finish within '
      '${_maxPolls * _pollInterval.inSeconds}s',
    );
  }

  // Announce a refresh for each executed operation so the matching screens
  // refetch. MutationSignal listeners react to any path, so an unknown op still
  // triggers a refresh via the '/assistant' fallback.
  void _notifyMutations(AiJobModel job) {
    final ops = job.result?.results ?? const <AiJobOperation>[];
    if (ops.isEmpty) {
      _mutationSignal.notify('/assistant');
      return;
    }
    for (final op in ops) {
      _mutationSignal.notify(_pathForOperation(op.name));
    }
  }

  String _pathForOperation(String name) {
    final n = name.toLowerCase();
    if (n.contains('task')) return '/tasks';
    if (n.contains('event') || n.contains('meet')) return '/events';
    if (n.contains('goal') || n.contains('finance')) return '/goals';
    if (n.contains('activit') || n.contains('relax') || n.contains('leisure')) {
      return '/activities';
    }
    return '/assistant';
  }

  void _log(String message) => debugPrint('[ai-backend] $message');
}
