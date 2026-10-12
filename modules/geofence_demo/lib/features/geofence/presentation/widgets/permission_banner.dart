import 'package:flutter/material.dart';

class PermissionBanner extends StatelessWidget {
  const PermissionBanner({super.key, required this.onRequest, required this.onOpenSettings});

  final VoidCallback onRequest;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    return MaterialBanner(
      content: const Text('Для работы в фоне нужны геолокация «Всегда» и уведомления.'),
      actions: [
        TextButton(onPressed: onRequest, child: const Text('Запросить')),
        TextButton(onPressed: onOpenSettings, child: const Text('Настройки')),
      ],
    );
  }
}
