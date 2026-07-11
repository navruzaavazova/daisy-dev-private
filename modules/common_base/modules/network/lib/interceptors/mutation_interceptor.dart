import 'package:network/network.dart';

/// HTTP verbs that change server state.
const _mutatingMethods = {'POST', 'PUT', 'PATCH', 'DELETE'};

/// Path segments whose writes should refresh the user's summary.
///
/// `assistant` matters most: voice- and text-created records are written by the
/// backend via `/assistant/voice-crud/` and `/assistant/text-crud/` and never
/// pass through a client repository. Hooking repositories would miss them
/// entirely; hooking the HTTP layer cannot.
const _watchedSegments = {
  'tasks',
  'events',
  'activities',
  'goals',
  'relationships',
  'interaction-logs',
  'health',
  'assistant',
};

/// Observes every successful backend mutation and announces it on
/// [MutationSignal].
///
/// Installed on the app's Dio client alongside `AuthInterceptor`. The OpenAI
/// client is a separate Dio instance, so AI calls can never self-trigger a
/// refresh loop.
///
/// Strictly an observer: it must never fail, delay, or alter a request.
class MutationInterceptor extends Interceptor {
  const MutationInterceptor({required MutationSignal signal})
      : _signal = signal;

  final MutationSignal _signal;

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    try {
      final request = response.requestOptions;
      if (_isMutation(request.method) && _isWatched(request.path)) {
        _signal.notify(request.path);
      }
    } catch (_) {
      // Observation is best-effort. A failure here must not surface to the
      // caller that just successfully saved something.
    }
    handler.next(response);
  }

  bool _isMutation(String method) =>
      _mutatingMethods.contains(method.toUpperCase());

  bool _isWatched(String path) =>
      _watchedSegments.any((segment) => path.contains('/$segment'));
}
