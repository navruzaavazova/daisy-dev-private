import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/core/permissions/permission_service.dart';
import 'package:geofence_demo/features/geofence/presentation/widgets/permission_banner.dart';

void main() {
  PermissionsState state({
    bool foreground = true,
    bool background = true,
    bool notifications = true,
    bool precise = true,
  }) => PermissionsState(
    foregroundLocation: foreground,
    backgroundLocation: background,
    notifications: notifications,
    preciseLocation: precise,
  );

  group('iOS', () {
    String text(PermissionsState s) => permissionHintText(s, isIos: true);

    test('no foreground location', () {
      expect(
        text(state(foreground: false, background: false)),
        'Разрешите доступ к геопозиции: «При использовании приложения» (не «Однократно»), затем «Всегда».',
      );
    });

    test('no foreground location hides the hints that depend on it', () {
      expect(text(state(foreground: false, background: false, precise: false)), permissionHintIosForeground);
    });

    test('reduced accuracy', () {
      expect(text(state(precise: false)), 'Включите «Точная геопозиция»: без неё iOS не отслеживает геозоны.');
    });

    test('no background location', () {
      expect(
        text(state(background: false)),
        'Для событий в фоне нужен доступ «Всегда». '
        'Если системный запрос не появился: Настройки → Геопозиция → «Всегда».',
      );
    });

    test('no notifications', () {
      expect(text(state(notifications: false)), 'Включите уведомления для Daisy AI в Настройках.');
    });

    test('several reasons are joined with a line break, in a fixed order', () {
      expect(
        text(state(background: false, notifications: false, precise: false)),
        '$permissionHintIosPrecise\n$permissionHintIosBackground\n$permissionHintIosNotifications',
      );
      expect(
        text(state(foreground: false, background: false, notifications: false)),
        '$permissionHintIosForeground\n$permissionHintIosNotifications',
      );
    });
  });

  group('Android', () {
    test('keeps the single generic text for any missing permission', () {
      for (final s in [
        state(foreground: false, background: false),
        state(background: false),
        state(notifications: false),
        state(foreground: false, background: false, notifications: false),
      ]) {
        expect(permissionHintText(s, isIos: false), 'Для работы в фоне нужны геолокация «Всегда» и уведомления.');
      }
    });
  });
}
