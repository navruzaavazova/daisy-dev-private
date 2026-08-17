import 'package:common_base/common_base.dart';

/// Whether the user has ever connected a health source.
///
/// Reads the same two flags the connect flow writes — `isAppleHealthSync` and
/// `isGoogleFitSync` — straight out of [LocalStorage], rather than importing
/// `health_sports`. That module is not a dependency of `main` (and the home
/// summary's DI notes say making it one would close a package cycle), but the
/// keys live in `common_base`, which both already share. `HealthPermissionStorage`
/// over in `health_sports` is a twelve-line wrapper over exactly this read.
///
/// Only a coarse answer is available, and deliberately so. True per-metric grants
/// can only be reported by Health Connect; iOS cannot report read status for
/// health data at all. A "steps denied" state that exists on one platform and
/// never fires on the other is two different states sharing a name — the same
/// objection that ruled `ActivityRingsService` out of the ring. So this answers
/// one honest question: has a source been connected at all?
class HealthSourceConnection {
  const HealthSourceConnection({required LocalStorage localStorage})
      : _localStorage = localStorage;

  final LocalStorage _localStorage;

  /// Name reported to the UI as the missing grant, so it can offer the connect
  /// flow rather than a metric-specific prompt it cannot satisfy.
  static const String permissionName = 'health';

  /// Each platform only ever writes its own flag, so checking both avoids
  /// needing `Platform` here — and keeps this testable without a host binding.
  bool get isConnected {
    final apple = _localStorage.getBool(LocalStorageKey.isAppleHealthSync) ?? false;
    final google = _localStorage.getBool(LocalStorageKey.isGoogleFitSync) ?? false;
    return apple || google;
  }
}
