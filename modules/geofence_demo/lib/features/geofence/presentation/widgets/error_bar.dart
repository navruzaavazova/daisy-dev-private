import 'package:flutter/material.dart';

/// Dismissible error line under the app bar. Announced by screen readers.
class ErrorBar extends StatelessWidget {
  const ErrorBar({super.key, required this.message, required this.onDismiss});

  final String message;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      liveRegion: true,
      child: Material(
        color: scheme.errorContainer,
        child: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Row(
            children: [
              Icon(Icons.error_outline, color: scheme.onErrorContainer),
              const SizedBox(width: 12),
              Expanded(
                child: Text(message, style: TextStyle(color: scheme.onErrorContainer)),
              ),
              IconButton(
                tooltip: 'Скрыть ошибку',
                icon: const Icon(Icons.close),
                color: scheme.onErrorContainer,
                onPressed: onDismiss,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
