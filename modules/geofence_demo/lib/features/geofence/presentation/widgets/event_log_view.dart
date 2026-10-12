import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/geofence_log_entry.dart';
import '../../domain/route_completion.dart';
import '../../domain/route_texts.dart';
import '../journal_item.dart';

/// «Вход в зону «Дом»» / «Выход из зоны «Дом»»;
/// при zoneName == null: «Вход в неизвестную зону» / «Выход из неизвестной зоны».
///
/// Uses the name snapshot stored with the entry, not the current zone name.
String eventLogTitle(GeofenceLogEntry entry) => switch ((entry.type, entry.zoneName)) {
  (GeofenceLogType.enter, final name?) => 'Вход в зону «$name»',
  (GeofenceLogType.exit, final name?) => 'Выход из зоны «$name»',
  (GeofenceLogType.enter, null) => 'Вход в неизвестную зону',
  (GeofenceLogType.exit, null) => 'Выход из неизвестной зоны',
};

/// «Маршрут «Дом → Работа» пройден»; without a name snapshot
/// «Маршрут пройден».
String routeCompletionTitle(RouteCompletion completion) => switch (completion.routeName) {
  final name? => 'Маршрут «$name» пройден',
  null => 'Маршрут пройден',
};

/// Single feed of zone events and route completions, newest first.
class EventLogView extends StatelessWidget {
  const EventLogView({super.key, required this.entries, this.completions = const []});

  /// Newest first.
  final List<GeofenceLogEntry> entries;

  /// Newest first.
  final List<RouteCompletion> completions;

  @override
  Widget build(BuildContext context) {
    final items = buildJournal(entries, completions);
    if (items.isEmpty) {
      return const Center(child: Text('Событий пока нет'));
    }
    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) => switch (items[index]) {
        ZoneEventItem(:final entry) => EventLogTile(entry: entry),
        RouteCompletionItem(:final completion) => RouteCompletionTile(completion: completion),
      },
    );
  }
}

class EventLogTile extends StatelessWidget {
  const EventLogTile({super.key, required this.entry});

  final GeofenceLogEntry entry;

  static final _format = DateFormat('dd.MM HH:mm:ss');

  @override
  Widget build(BuildContext context) {
    final isEnter = entry.type == GeofenceLogType.enter;
    return ListTile(
      dense: true,
      leading: Icon(isEnter ? Icons.login : Icons.logout, color: isEnter ? Colors.green : Colors.orange),
      title: Text(eventLogTitle(entry)),
      subtitle: entry.latitude != null
          ? Text(
              '${entry.latitude!.toStringAsFixed(5)}, '
              '${entry.longitude!.toStringAsFixed(5)}',
            )
          : null,
      trailing: Text(_format.format(entry.timestamp.toLocal())),
    );
  }
}

class RouteCompletionTile extends StatelessWidget {
  const RouteCompletionTile({super.key, required this.completion});

  final RouteCompletion completion;

  static final _format = DateFormat('dd.MM HH:mm:ss');

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      leading: Icon(Icons.route, color: Theme.of(context).colorScheme.primary),
      title: Text(routeCompletionTitle(completion)),
      subtitle: Text(formatRouteDuration(completion.duration)),
      trailing: Text(_format.format(completion.arrivedAt.toLocal())),
    );
  }
}
