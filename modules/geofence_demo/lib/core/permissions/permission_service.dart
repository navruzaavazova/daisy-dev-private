import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionsState {
  const PermissionsState({
    required this.foregroundLocation,
    required this.backgroundLocation,
    required this.notifications,
    this.preciseLocation = true,
  });

  final bool foregroundLocation;
  final bool backgroundLocation;
  final bool notifications;

  /// iOS "Precise Location" switch. Region monitoring doesn't work without
  /// it. Always `true` on Android and while it can't be determined.
  final bool preciseLocation;

  /// Geofence events in background/locked/killed state need "Always" location.
  bool get readyForBackground => foregroundLocation && backgroundLocation && notifications && preciseLocation;
}

typedef PermissionCall = Future<PermissionStatus> Function(Permission permission);
typedef LocationAccuracyReader = Future<LocationAccuracyStatus> Function();
typedef TargetPlatformReader = TargetPlatform Function();

Future<PermissionStatus> _requestPermission(Permission permission) => permission.request();
Future<PermissionStatus> _readStatus(Permission permission) => permission.status;
TargetPlatform _defaultPlatform() => defaultTargetPlatform;

/// Requests permissions in the order the OSes require.
///
/// Android 11+ and iOS both refuse to grant background location in a single
/// step: "while in use" must be granted first, then upgraded to "always"
/// (Android sends the user to system settings for that).
///
/// On iOS the result of the "always" request in [requestAll] is preliminary:
/// permission_handler answers `denied` while the system prompt is still open,
/// and the prompt is shown only once. The truth comes from [current] on resume.
class PermissionService {
  const PermissionService({
    this.request = _requestPermission,
    this.status = _readStatus,
    this.accuracy = Geolocator.getLocationAccuracy,
    this.platform = _defaultPlatform,
  });

  /// Test seams; the defaults call the plugins.
  @visibleForTesting
  final PermissionCall request;
  @visibleForTesting
  final PermissionCall status;
  @visibleForTesting
  final LocationAccuracyReader accuracy;
  @visibleForTesting
  final TargetPlatformReader platform;

  Future<PermissionsState> requestAll() async {
    final foreground = await request(Permission.locationWhenInUse);
    var background = PermissionStatus.denied;
    if (foreground.isGranted) {
      background = await request(Permission.locationAlways);
    }
    final notifications = await request(Permission.notification);

    return PermissionsState(
      foregroundLocation: foreground.isGranted,
      backgroundLocation: background.isGranted,
      notifications: notifications.isGranted || notifications.isProvisional,
      preciseLocation: await _preciseLocation(foregroundGranted: foreground.isGranted),
    );
  }

  Future<PermissionsState> current() async {
    final foreground = await status(Permission.locationWhenInUse);
    final background = await status(Permission.locationAlways);
    final notifications = await status(Permission.notification);
    return PermissionsState(
      foregroundLocation: foreground.isGranted,
      backgroundLocation: background.isGranted,
      notifications: notifications.isGranted || notifications.isProvisional,
      preciseLocation: await _preciseLocation(foregroundGranted: foreground.isGranted),
    );
  }

  Future<bool> openSettings() => openAppSettings();

  /// iOS only, and only once location is granted: before that the accuracy
  /// is meaningless. Unknown counts as precise, so a plugin failure doesn't
  /// show a hint the user can't act on.
  Future<bool> _preciseLocation({required bool foregroundGranted}) async {
    if (platform() != TargetPlatform.iOS || !foregroundGranted) return true;
    try {
      return await accuracy() != LocationAccuracyStatus.reduced;
    } catch (e) {
      debugPrint('Failed to read location accuracy: $e');
      return true;
    }
  }
}
