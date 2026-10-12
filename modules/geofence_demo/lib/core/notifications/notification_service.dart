import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Thin wrapper over local notifications.
///
/// Safe to use from the geofence background isolate: each isolate gets its own
/// plugin instance and must call [init] before [show].
class NotificationService {
  NotificationService._();

  static final instance = NotificationService._();

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  /// Must differ from DAISY's push channel (`PushNotificationService.channelId`).
  @visibleForTesting
  static const channelId = 'geofence_events';

  /// Same small icon as DAISY push: FLN stores the default icon process-wide,
  /// so initializing with another one would change DAISY's push icon.
  @visibleForTesting
  static const androidIcon = 'ic_notification';

  static const _channel = AndroidNotificationDetails(
    channelId,
    'Геозоны',
    channelDescription: 'Уведомления о входе и выходе из геозоны',
    importance: Importance.high,
    priority: Priority.high,
    icon: androidIcon,
  );

  Future<void> init() async {
    if (_initialized) return;
    _initialized =
        await _plugin.initialize(
          settings: const InitializationSettings(
            android: AndroidInitializationSettings(androidIcon),
            // Permissions are requested via permission_handler, not here.
            iOS: DarwinInitializationSettings(
              requestAlertPermission: false,
              requestBadgePermission: false,
              requestSoundPermission: false,
            ),
          ),
        ) ??
        false;
  }

  /// Pass [id] to control which notification replaces which; by default it's
  /// derived from the current time.
  Future<void> show({required String title, String? body, int? id}) async {
    if (!_initialized) {
      debugPrint('NotificationService.show called before init');
      return;
    }
    await _plugin.show(
      // Unique id so enter/exit don't replace each other in the shade.
      id: id ?? DateTime.now().millisecondsSinceEpoch ~/ 1000 % 0x7FFFFFFF,
      title: title,
      body: body,
      notificationDetails: const NotificationDetails(
        android: _channel,
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBanner: true,
          presentSound: true,
          // timeSensitive needs an extra entitlement; not worth it for a demo.
          interruptionLevel: InterruptionLevel.active,
        ),
      ),
    );
  }
}
