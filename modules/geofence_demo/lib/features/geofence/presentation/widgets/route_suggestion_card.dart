import 'package:flutter/material.dart';

import '../../domain/geofence_route.dart';
import '../../domain/route_suggestions.dart';
import '../../domain/route_texts.dart';

/// «Подсказка: Дом → Работа» with «Скрыть» / «Создать».
class RouteSuggestionCard extends StatelessWidget {
  const RouteSuggestionCard({
    super.key,
    required this.title,
    required this.suggestion,
    required this.onAccept,
    required this.onDismiss,
    this.enabled = true,
  });

  /// «Дом → Работа».
  final String title;
  final RouteSuggestion suggestion;
  final VoidCallback onAccept;
  final VoidCallback onDismiss;

  /// `false` disables «Создать» (e.g. while busy). «Скрыть» stays available:
  /// it doesn't conflict with other actions.
  final bool enabled;

  static final _lookbackDays = RouteRules.suggestionLookback.inDays;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      color: scheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.auto_awesome, size: 20, color: scheme.primary),
                const SizedBox(width: 8),
                Expanded(child: Text('Подсказка: $title', style: textTheme.titleSmall)),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${timesText(suggestion.count)} за $_lookbackDays дней · '
              'обычно ${formatRouteDuration(suggestion.typicalDuration)}',
              style: textTheme.bodySmall,
            ),
            OverflowBar(
              alignment: MainAxisAlignment.end,
              overflowAlignment: OverflowBarAlignment.end,
              children: [
                TextButton(onPressed: onDismiss, child: const Text('Скрыть')),
                FilledButton.tonal(onPressed: enabled ? onAccept : null, child: const Text('Создать')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
