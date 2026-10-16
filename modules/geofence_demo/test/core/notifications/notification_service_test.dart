import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/core/notifications/notification_service.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notification/notification.dart' show PushNotificationService;

class _MockPlugin extends Mock implements FlutterLocalNotificationsPlugin {}

void main() {
  test('geofence channel differs from the DAISY push channel', () {
    expect(NotificationService.channelId, isNot(PushNotificationService.channelId));
  });

  test('uses the same default small icon as DAISY push', () {
    // FLN stores the default icon process-wide; another icon would change DAISY push icons.
    expect(NotificationService.androidIcon, 'ic_notification');
  });

  group('init/show', () {
    late _MockPlugin plugin;
    late NotificationService service;

    When<Future<bool?>> whenInitialize() => when(() => plugin.initialize(settings: any(named: 'settings')));

    void verifyShowNever() => verifyNever(
      () => plugin.show(
        id: any(named: 'id'),
        title: any(named: 'title'),
        body: any(named: 'body'),
        notificationDetails: any(named: 'notificationDetails'),
      ),
    );

    setUpAll(() {
      registerFallbackValue(const InitializationSettings());
      registerFallbackValue(const NotificationDetails());
    });

    setUp(() {
      plugin = _MockPlugin();
      service = NotificationService.forTesting(plugin);
      when(
        () => plugin.show(
          id: any(named: 'id'),
          title: any(named: 'title'),
          body: any(named: 'body'),
          notificationDetails: any(named: 'notificationDetails'),
        ),
      ).thenAnswer((_) async {});
    });

    // iOS: initialize() returns "permissions granted", false when nothing is requested there.
    for (final result in [false, null, true]) {
      test('show works after initialize returned $result', () async {
        whenInitialize().thenAnswer((_) async => result);

        await service.init();
        await service.show(id: 7, title: 'Вы вошли в зону');

        verify(
          () => plugin.show(
            id: 7,
            title: 'Вы вошли в зону',
            body: null,
            notificationDetails: any(named: 'notificationDetails'),
          ),
        ).called(1);
      });
    }

    test('initialize does not request iOS permissions', () async {
      whenInitialize().thenAnswer((_) async => false);

      await service.init();

      final settings =
          verify(() => plugin.initialize(settings: captureAny(named: 'settings'))).captured.single
              as InitializationSettings;
      expect(settings.iOS!.requestAlertPermission, isFalse);
      expect(settings.iOS!.requestBadgePermission, isFalse);
      expect(settings.iOS!.requestSoundPermission, isFalse);
      expect(settings.android!.defaultIcon, NotificationService.androidIcon);
    });

    test('show is a no-op when initialize threw', () async {
      whenInitialize().thenThrow(Exception('boom'));

      await expectLater(service.init(), throwsException);
      await service.show(title: 'Вы вошли в зону');

      verifyShowNever();
    });

    test('show is a no-op before init', () async {
      await service.show(title: 'Вы вошли в зону');

      verifyShowNever();
      verifyNever(() => plugin.initialize(settings: any(named: 'settings')));
    });

    test('second init does not initialize the plugin again', () async {
      whenInitialize().thenAnswer((_) async => false);

      await service.init();
      await service.init();

      verify(() => plugin.initialize(settings: any(named: 'settings'))).called(1);
    });

    test('init is retried after a failure', () async {
      whenInitialize().thenThrow(Exception('boom'));
      await expectLater(service.init(), throwsException);
      whenInitialize().thenAnswer((_) async => false);

      await service.init();
      await service.show(id: 1, title: 't');

      verify(
        () => plugin.show(
          id: 1,
          title: 't',
          body: null,
          notificationDetails: any(named: 'notificationDetails'),
        ),
      ).called(1);
    });
  });
}
