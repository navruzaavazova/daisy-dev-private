import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/core/notifications/notification_service.dart';
import 'package:notification/notification.dart' show PushNotificationService;

void main() {
  test('geofence channel differs from the DAISY push channel', () {
    expect(NotificationService.channelId, isNot(PushNotificationService.channelId));
  });

  test('uses the same default small icon as DAISY push', () {
    // FLN stores the default icon process-wide; another icon would change DAISY push icons.
    expect(NotificationService.androidIcon, 'ic_notification');
  });
}
