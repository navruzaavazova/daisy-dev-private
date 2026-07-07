import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:network/network.dart';

/// [CrashReporter] backed by Firebase Crashlytics.
///
/// Records failures as non-fatals so they appear in the dashboard for triage
/// without being counted as crashes. Deliberately swallows its own errors:
/// crash reporting must never throw back into the request path.
class CrashlyticsCrashReporter implements CrashReporter {
  const CrashlyticsCrashReporter(this._crashlytics);

  final FirebaseCrashlytics _crashlytics;

  @override
  void recordNonFatal(
    Object error,
    StackTrace stackTrace, {
    String? reason,
  }) {
    try {
      _crashlytics.recordError(
        error,
        stackTrace,
        reason: reason,
        fatal: false,
      );
    } catch (_) {
      // Never let reporting failures propagate into caller code.
    }
  }
}
