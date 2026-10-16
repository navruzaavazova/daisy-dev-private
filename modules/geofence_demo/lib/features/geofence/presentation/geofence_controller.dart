import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/permissions/permission_service.dart';
import '../data/geofence_repository.dart';
import '../domain/geofence_zone.dart';
import '../domain/geofence_zone_exception.dart';
import '../domain/zone_name_rules.dart' as name_rules;
import 'zone_draft.dart';
import 'zone_error_text.dart';

/// Zone list screen state: stored zones, a draft of a new zone, selection,
/// permissions and the user's location.
///
/// The event log lives in `EventLogController`: it is refreshed from the
/// background isolate and must not rebuild the zone UI.
class GeofenceController extends ChangeNotifier {
  GeofenceController({GeofenceRepository? repository, PermissionService? permissions, bool? isIos})
    : _repository = repository ?? GeofenceRepository(),
      _permissions = permissions ?? const PermissionService(),
      _isIos = isIos ?? defaultTargetPlatform == TargetPlatform.iOS;

  static const minRadius = GeofenceZone.minRadiusMeters;
  static const maxRadius = GeofenceZone.maxRadiusMeters;
  static const defaultRadius = 150.0;
  static const maxZones = GeofenceRepository.maxZones;

  static const _busyText = 'Дождитесь завершения предыдущего действия';
  static const _noDraftText = 'Зона не выбрана на карте';
  static const _noLocationPermissionText = 'Нет разрешения на геолокацию';

  final GeofenceRepository _repository;
  final PermissionService _permissions;
  final bool _isIos;

  List<GeofenceZone> _zones = const [];
  ZoneDraft? _draft;
  String? _selectedZoneId;
  Set<String> _unregistered = {};
  PermissionsState? _permissionsState;
  LatLng? _myLocation;
  bool _initialized = false;
  bool _busy = false;
  String? _error;
  bool _disposed = false;

  /// Storage order.
  List<GeofenceZone> get zones => UnmodifiableListView(_zones);
  ZoneDraft? get draft => _draft;
  String? get selectedZoneId => _selectedZoneId;

  /// Zones the OS refused to (re)register on [init]; retried on next launch.
  Set<String> get unregisteredZoneIds => UnmodifiableSetView(_unregistered);
  PermissionsState? get permissionsState => _permissionsState;
  LatLng? get myLocation => _myLocation;
  bool get initialized => _initialized;
  bool get busy => _busy;

  /// Error of a non-dialog action (init, delete, permissions).
  String? get error => _error;

  GeofenceZone? get selectedZone => _zones.where((z) => z.id == _selectedZoneId).firstOrNull;
  bool get limitReached => _zones.length >= maxZones;
  bool get canAddZone => _initialized && !_busy && !limitReached;
  bool get canSaveDraft => _draft != null && canAddZone;
  bool get canDeleteAll => _zones.isNotEmpty && !_busy;

  Future<void> init() async {
    _busy = true;
    _notify();
    try {
      // Permissions first: reconcile may (re)register zones and needs them.
      _permissionsState = await _permissions.requestAll();
    } catch (e) {
      _error = zoneErrorText(e);
    }
    // A failed reconcile must not hide stored zones, so zones() runs anyway.
    try {
      final result = await _repository.init();
      _unregistered = result.failedIds.toSet();
      if (result.failedIds.isNotEmpty) {
        _error = 'Не удалось восстановить зон: ${result.failedIds.length}';
      }
    } catch (e) {
      _error = zoneErrorText(e);
    }
    try {
      _zones = await _repository.zones();
    } catch (e) {
      _zones = const [];
      _error ??= zoneErrorText(e);
    }
    _initialized = true;
    _busy = false;
    _notify();
    await refreshMyLocation();
  }

  /// Called on app resume: the user may have changed permissions in system
  /// settings.
  Future<void> onResumed() async {
    try {
      _permissionsState = await _permissions.current();
    } catch (e) {
      debugPrint('Failed to read permissions: $e');
    }
    _notify();
  }

  Future<void> requestPermissions() async {
    if (_busy) return;
    _busy = true;
    _error = null;
    _notify();
    try {
      _permissionsState = await _permissions.requestAll();
    } catch (e) {
      _error = zoneErrorText(e);
    } finally {
      _busy = false;
      _notify();
    }
  }

  Future<bool> openSettings() => _permissions.openSettings();

  Future<void> refreshMyLocation() async {
    if (_permissionsState?.foregroundLocation != true) return;
    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, timeLimit: Duration(seconds: 15)),
      );
      _myLocation = LatLng(position.latitude, position.longitude);
      _notify();
    } catch (e) {
      debugPrint('Failed to get current position: $e');
    }
  }

  /// Creates a draft at [point] or moves the existing one (radius is kept).
  /// Returns `false` if a zone can't be added now.
  bool startDraft(LatLng point) {
    if (!canAddZone) return false;
    _draft = _draft?.copyWith(center: point) ?? ZoneDraft(center: point, radiusMeters: defaultRadius);
    _selectedZoneId = null;
    _notify();
    return true;
  }

  void setDraftRadius(double value) {
    final draft = _draft;
    if (draft == null) return;
    _draft = draft.copyWith(radiusMeters: value.clamp(minRadius, maxRadius));
    _notify();
  }

  void cancelDraft() {
    if (_draft == null) return;
    _draft = null;
    _notify();
  }

  /// `null` on success; otherwise an error text for the dialog. Never touches
  /// [error]. On failure the draft is kept so the user can retry.
  Future<String?> saveDraft(String name) async {
    final draft = _draft;
    if (draft == null) return _noDraftText;
    // Non-null: the dialog would close as on success otherwise.
    if (_busy) return _busyText;
    // iOS reports no error when a region is registered without permission
    // (the native createGeofence always succeeds), so check here. Android
    // throws missingLocationPermission from the repository instead.
    if (_isIos && _permissionsState?.foregroundLocation != true) return _noLocationPermissionText;
    _busy = true;
    _notify();
    try {
      final zone = await _repository.addZone(
        name: name,
        latitude: draft.center.latitude,
        longitude: draft.center.longitude,
        radiusMeters: draft.radiusMeters,
      );
      _zones = [..._zones, zone];
      _draft = null;
      _selectedZoneId = zone.id;
      return null;
    } catch (e) {
      // Out of sync with storage: show the real list.
      if (e is ZoneLimitReachedException) await _reloadZones();
      return zoneErrorText(e);
    } finally {
      _busy = false;
      _notify();
    }
  }

  /// Same contract as [saveDraft]. Keeps the zone's position in the list.
  Future<String?> renameZone(String id, String name) async {
    if (_busy) return _busyText;
    _busy = true;
    _notify();
    try {
      final renamed = await _repository.renameZone(id, name);
      _zones = [for (final z in _zones) z.id == id ? renamed : z];
      return null;
    } catch (e) {
      if (e is ZoneNotFoundException) await _reloadZones();
      return zoneErrorText(e);
    } finally {
      _busy = false;
      _notify();
    }
  }

  /// Errors go to [error].
  Future<void> deleteZone(String id) async {
    if (_busy) return;
    _busy = true;
    _error = null;
    _notify();
    try {
      await _repository.removeZone(id);
      _zones = _zones.where((z) => z.id != id).toList();
      _unregistered = {..._unregistered}..remove(id);
      if (_selectedZoneId == id) _selectedZoneId = null;
    } catch (e) {
      _error = zoneErrorText(e);
    } finally {
      _busy = false;
      _notify();
    }
  }

  /// Errors go to [error]. The draft is left as is.
  Future<void> deleteAllZones() async {
    if (!canDeleteAll) return;
    _busy = true;
    _error = null;
    _notify();
    try {
      await _repository.removeAllZones();
      _zones = const [];
      _unregistered = {};
      _selectedZoneId = null;
    } catch (e) {
      _error = zoneErrorText(e);
      // Might have partially succeeded.
      await _reloadZones();
    } finally {
      _busy = false;
      _notify();
    }
  }

  /// Toggles selection; unknown id clears it. Ignored while a draft exists:
  /// map taps then only move the draft.
  void selectZone(String? id) {
    if (_draft != null) return;
    final known = _zones.any((z) => z.id == id);
    _selectedZoneId = (id == _selectedZoneId || !known) ? null : id;
    _notify();
  }

  void dismissError() {
    if (_error == null) return;
    _error = null;
    _notify();
  }

  /// Local check for the name dialog against the current list: error text or
  /// `null`. The repository checks again on save.
  String? validateZoneName(String name, {String? exceptZoneId}) {
    try {
      final trimmed = name_rules.validateZoneName(name);
      name_rules.checkZoneNameUnique(_zones.where((z) => z.id != exceptZoneId), trimmed);
      return null;
    } on GeofenceZoneException catch (e) {
      return zoneErrorText(e);
    }
  }

  /// First free «Зона N», N = 1, 2, …
  String suggestZoneName() {
    final taken = {for (final z in _zones) z.name.toLowerCase()};
    for (var n = 1; ; n++) {
      final name = 'Зона $n';
      if (!taken.contains(name.toLowerCase())) return name;
    }
  }

  /// Best effort; drops ids that disappeared from selection and
  /// [unregisteredZoneIds].
  Future<void> _reloadZones() async {
    try {
      _zones = await _repository.zones();
      final ids = {for (final z in _zones) z.id};
      _unregistered = _unregistered.intersection(ids);
      if (!ids.contains(_selectedZoneId)) _selectedZoneId = null;
    } catch (e) {
      debugPrint('Failed to reload zones: $e');
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
