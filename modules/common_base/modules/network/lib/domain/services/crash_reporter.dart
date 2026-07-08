/// Port for reporting non-fatal errors to a crash-reporting backend.
///
/// Lives in the network module so the error handler can report failures
/// without depending on Firebase directly. The app layer supplies the concrete
/// implementation (e.g. a Firebase Crashlytics adapter) and wires it via DI.
abstract interface class CrashReporter {
  /// Records a non-fatal error so it surfaces in the dashboard without being
  /// counted as a crash.
  ///
  /// Implementations MUST NOT throw — reporting an error must never break the
  /// request path that produced it.
  void recordNonFatal(
    Object error,
    StackTrace stackTrace, {
    String? reason,
  });
}
