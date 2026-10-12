import 'dart:async';
import 'dart:collection';
import 'dart:isolate';

import 'package:flutter/foundation.dart';

import '../data/geofence_callback.dart';
import '../data/geofence_log_storage.dart';
import '../data/route_completion_storage.dart';
import '../domain/geofence_log_entry.dart';
import '../domain/route_completion.dart';

/// Journal: zone events and route completions, with live refresh from the
/// background geofence isolate.
class EventLogController extends ChangeNotifier {
  EventLogController({
    GeofenceLogStorage? storage,
    RouteCompletionStorage? completionStorage,
    ReceivePort Function() registerPort = registerGeofenceEventsPort,
  }) : _registerPort = registerPort,
       _storage = storage ?? GeofenceLogStorage(),
       _completionStorage = completionStorage ?? RouteCompletionStorage();

  final GeofenceLogStorage _storage;
  final RouteCompletionStorage _completionStorage;
  final ReceivePort Function() _registerPort;

  ReceivePort? _port;
  StreamSubscription<dynamic>? _sub;
  List<GeofenceLogEntry> _entries = const [];
  List<RouteCompletion> _completions = const [];

  /// Only the result of the latest [reload] is applied.
  int _loadSeq = 0;
  bool _disposed = false;

  /// Newest first.
  List<GeofenceLogEntry> get entries => UnmodifiableListView(_entries);

  /// Newest first.
  List<RouteCompletion> get completions => UnmodifiableListView(_completions);

  /// Each message from the callback isolate triggers [reload]. Repeated
  /// calls only reload: the port is registered once.
  Future<void> init() async {
    if (_disposed) return;
    if (_port == null) {
      final port = _port = _registerPort();
      _sub = port.listen((_) => reload());
    }
    await reload();
  }

  /// Both lists load in parallel; a list that failed to load stays as it
  /// was.
  Future<void> reload() async {
    final seq = ++_loadSeq;
    final (entries, completions) = await (
      _tryLoad(_storage.load, 'geofence log'),
      _tryLoad(_completionStorage.load, 'route log'),
    ).wait;
    if (_disposed || seq != _loadSeq) return;
    if (entries == null && completions == null) return;
    if (entries != null) _entries = entries;
    if (completions != null) _completions = completions;
    notifyListeners();
  }

  /// Clears both lists.
  Future<void> clear() async {
    await (_tryRun(_storage.clear, 'geofence log'), _tryRun(_completionStorage.clear, 'route log')).wait;
    await reload();
  }

  static Future<T?> _tryLoad<T>(Future<T> Function() load, String what) async {
    try {
      return await load();
    } catch (e) {
      debugPrint('Failed to load $what: $e');
      return null;
    }
  }

  static Future<void> _tryRun(Future<void> Function() run, String what) async {
    try {
      await run();
    } catch (e) {
      debugPrint('Failed to clear $what: $e');
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _sub?.cancel();
    _port?.close();
    super.dispose();
  }
}
