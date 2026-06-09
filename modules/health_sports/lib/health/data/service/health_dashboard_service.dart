import 'dart:io';

import 'package:health_sports/health_sports.dart';

class HealthDashboardService {
  const HealthDashboardService({
    required AppleHealthService appleHealthService,
    required GoogleFitService googleFitService,
    required HealthPermissionStorage permissionStorage,
  })  : _appleHealthService = appleHealthService,
        _googleFitService = googleFitService,
        _permissionStorage = permissionStorage;

  final AppleHealthService _appleHealthService;
  final GoogleFitService _googleFitService;
  final HealthPermissionStorage _permissionStorage;

  Future<HealthDashboardMetrics> fetchMetrics() async {
    if (Platform.isIOS) {
      final authorized = await _appleHealthService.requestPermissions();
      await _permissionStorage.saveSyncEnabled(authorized);
      try {
        return await _appleHealthService.fetchDashboardMetrics();
      } catch (_) {
        return HealthDashboardMetrics.empty(sourceName: 'Apple Health');
      }
    }

    if (Platform.isAndroid) {
      await _googleFitService.requestPermissions();
      try {
        return await _googleFitService.fetchDashboardMetrics();
      } catch (_) {
        return HealthDashboardMetrics.empty(sourceName: 'Google Fit');
      }
    }

    return HealthDashboardMetrics.empty(sourceName: 'Health');
  }
}
