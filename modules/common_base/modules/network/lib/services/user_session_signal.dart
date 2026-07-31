import 'dart:async';

/// Announces the backend id of the currently authenticated user.
///
/// Lives in the network leaf package (like [MutationSignal]) so the account
/// module that feeds it and the modules that react to it (e.g. subscription)
/// depend only on this package, never on each other — layering stays acyclic.
///
/// `null` means "no authenticated user" (logged out).
class UserSessionSignal {
  int? _currentUserId;
  final _controller = StreamController<int?>.broadcast();

  /// Last announced user id, for consumers created after the announcement.
  int? get currentUserId => _currentUserId;

  /// Emits on every user change: an id after login/profile load, null on logout.
  Stream<int?> get stream => _controller.stream;

  /// No-op when the id hasn't changed, so repeated profile refreshes don't
  /// re-trigger consumers.
  void notify(int? userId) {
    if (_currentUserId == userId) return;
    _currentUserId = userId;
    if (_controller.isClosed) return;
    _controller.add(userId);
  }

  Future<void> dispose() => _controller.close();
}
