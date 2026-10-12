import 'package:permission_handler/permission_handler.dart';

class PermissionsState {
  const PermissionsState({
    required this.foregroundLocation,
    required this.backgroundLocation,
    required this.notifications,
  });

  final bool foregroundLocation;
  final bool backgroundLocation;
  final bool notifications;

  /// Geofence events in background/locked/killed state need "Always" location.
  bool get readyForBackground => foregroundLocation && backgroundLocation && notifications;
}

/// Requests permissions in the order the OSes require.
///
/// Android 11+ and iOS both refuse to grant background location in a single
/// step: "while in use" must be granted first, then upgraded to "always"
/// (Android sends the user to system settings for that).
class PermissionService {
  const PermissionService();

  Future<PermissionsState> requestAll() async {
    final foreground = await Permission.locationWhenInUse.request();
    var background = PermissionStatus.denied;
    if (foreground.isGranted) {
      background = await Permission.locationAlways.request();
    }
    final notifications = await Permission.notification.request();

    return PermissionsState(
      foregroundLocation: foreground.isGranted,
      backgroundLocation: background.isGranted,
      notifications: notifications.isGranted || notifications.isProvisional,
    );
  }

  Future<PermissionsState> current() async {
    final foreground = await Permission.locationWhenInUse.status;
    final background = await Permission.locationAlways.status;
    final notifications = await Permission.notification.status;
    return PermissionsState(
      foregroundLocation: foreground.isGranted,
      backgroundLocation: background.isGranted,
      notifications: notifications.isGranted || notifications.isProvisional,
    );
  }

  Future<bool> openSettings() => openAppSettings();
}
