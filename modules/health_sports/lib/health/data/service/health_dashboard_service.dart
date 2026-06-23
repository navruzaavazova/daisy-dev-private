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
      // Разрешение запрашиваем только если его ещё нет. Иначе системный лист
      // HealthKit всплывает повторно (пустым) поверх дашборда при каждом заходе.
      // iOS не отдаёт реальный read-статус, поэтому ориентируемся на флаг,
      // выставленный в явном connect-флоу.
      if (!_permissionStorage.getSyncEnabled()) {
        final authorized = await _appleHealthService.requestPermissions();
        await _permissionStorage.saveSyncEnabled(authorized);
        if (!authorized) {
          return HealthDashboardMetrics.empty(sourceName: 'Apple Health');
        }
      }
      try {
        return await _appleHealthService.fetchDashboardMetrics();
      } catch (_) {
        return HealthDashboardMetrics.empty(sourceName: 'Apple Health');
      }
    }

    if (Platform.isAndroid) {
      // Android (Health Connect) отдаёт реальный статус — проверяем его и
      // дёргаем системный запрос только при отсутствии гранта.
      if (!await _googleFitService.hasCorePermissions()) {
        final authorized = await _googleFitService.requestPermissions();
        if (!authorized) {
          return HealthDashboardMetrics.empty(sourceName: 'Google Fit');
        }
      }
      try {
        return await _googleFitService.fetchDashboardMetrics();
      } catch (_) {
        return HealthDashboardMetrics.empty(sourceName: 'Google Fit');
      }
    }

    return HealthDashboardMetrics.empty(sourceName: 'Health');
  }
}
