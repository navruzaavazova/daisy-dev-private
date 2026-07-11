import 'dart:async';

/// Broadcasts "something was written to the backend".
///
/// Lives in the network leaf package so the interceptor that feeds it has no
/// dependency on any feature module — features subscribe, network never imports
/// them. This keeps the layering acyclic.
///
/// Deliberately carries only the request path, not a payload: consumers
/// re-query current state rather than trusting a locally-observed delta.
class MutationSignal {
  final _controller = StreamController<String>.broadcast();

  /// Emits the request path of every successful backend mutation.
  Stream<String> get stream => _controller.stream;

  /// Never throws — observing a write must not be able to fail the write.
  void notify(String path) {
    if (_controller.isClosed) return;
    _controller.add(path);
  }

  Future<void> dispose() => _controller.close();
}
