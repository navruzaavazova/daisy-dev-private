import 'dart:io';

import 'package:health_sports/health_sports.dart';

/// Имена именованных регистраций [HealthBackendSyncService] в get_it.
///
/// Движок один, а экземпляра два — по одному на платформенный источник, — и
/// различить их иначе нечем: тип у обоих одинаковый.
abstract final class HealthSyncInstance {
  static const apple = 'apple_health_sync';
  static const google = 'google_fit_sync';
}

/// Выбирает платформенный синк, как это уже делает [HealthDashboardService]
/// для чтения метрик.
class HealthSyncCoordinator {
  const HealthSyncCoordinator({
    required HealthBackendSyncService appleSync,
    required HealthBackendSyncService googleSync,
  })  : _appleSync = appleSync,
        _googleSync = googleSync;

  final HealthBackendSyncService _appleSync;
  final HealthBackendSyncService _googleSync;

  /// `null` — платформа без нативного источника здоровья.
  Future<HealthSyncResult?> sync({bool force = false}) {
    if (Platform.isIOS) return _appleSync.sync(force: force);
    if (Platform.isAndroid) return _googleSync.sync(force: force);
    return Future<HealthSyncResult?>.value();
  }
}
