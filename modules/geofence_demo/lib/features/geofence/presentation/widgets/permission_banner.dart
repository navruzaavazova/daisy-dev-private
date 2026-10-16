import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../core/permissions/permission_service.dart';

const permissionHintAndroid = 'Для работы в фоне нужны геолокация «Всегда» и уведомления.';
const permissionHintIosForeground =
    'Разрешите доступ к геопозиции: «При использовании приложения» (не «Однократно»), затем «Всегда».';
const permissionHintIosPrecise = 'Включите «Точная геопозиция»: без неё iOS не отслеживает геозоны.';
const permissionHintIosBackground =
    'Для событий в фоне нужен доступ «Всегда». Если системный запрос не появился: Настройки → Геопозиция → «Всегда».';
const permissionHintIosNotifications = 'Включите уведомления для Daisy AI в Настройках.';

/// What is missing for background geofencing, one reason per line.
///
/// iOS gets specific steps: its "Always" prompt is shown once and the choice
/// "Once" blocks it for good, so the user has to be told where to go.
/// Android keeps the single generic text.
String permissionHintText(PermissionsState s, {required bool isIos}) {
  if (!isIos) return permissionHintAndroid;
  return [
    if (!s.foregroundLocation)
      permissionHintIosForeground
    else ...[
      // Both depend on the foreground grant and make no sense before it.
      if (!s.preciseLocation) permissionHintIosPrecise,
      if (!s.backgroundLocation) permissionHintIosBackground,
    ],
    if (!s.notifications) permissionHintIosNotifications,
  ].join('\n');
}

class PermissionBanner extends StatelessWidget {
  const PermissionBanner({super.key, required this.state, required this.onRequest, required this.onOpenSettings});

  final PermissionsState state;
  final VoidCallback onRequest;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    return MaterialBanner(
      content: Text(permissionHintText(state, isIos: defaultTargetPlatform == TargetPlatform.iOS)),
      actions: [
        TextButton(onPressed: onRequest, child: const Text('Запросить')),
        TextButton(onPressed: onOpenSettings, child: const Text('Настройки')),
      ],
    );
  }
}
