import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../domain/geofence_zone.dart';
import '../zone_draft.dart';

/// Map with all zones, the draft and the user's location.
///
/// State is never conveyed by color alone: the draft has its own icon and
/// label, the selected zone is `selected` in semantics.
class GeofenceZonesMap extends StatelessWidget {
  const GeofenceZonesMap({
    super.key,
    this.mapController,
    required this.zones,
    this.selectedZoneId,
    this.unregisteredZoneIds = const {},
    this.draft,
    this.myLocation,
    this.routeLines = const [],
    this.onMapTap,
    this.onZoneTap,
    this.onMapReady,
    this.onUserGesture,
    this.initialCenter = fallbackCenter,
    this.showTiles = true,
  });

  /// Used until the first location fix or zone arrives.
  static const fallbackCenter = LatLng(41.3111, 69.2797); // Tashkent

  static const _zoneColor = Colors.green;
  static const _draftColor = Colors.blue;
  static const _unregisteredColor = Colors.grey;

  // Not const: the constructor asserts on the segments list.
  static final _routePattern = StrokePattern.dashed(segments: const [12, 8]);

  final MapController? mapController;
  final List<GeofenceZone> zones;
  final String? selectedZoneId;
  final Set<String> unregisteredZoneIds;
  final ZoneDraft? draft;
  final LatLng? myLocation;

  /// Dashed lines between zone centers, one per route. No direction arrow.
  final List<({LatLng from, LatLng to})> routeLines;
  final ValueChanged<LatLng>? onMapTap;

  /// `null`: markers don't take taps, they fall through to [onMapTap].
  final ValueChanged<GeofenceZone>? onZoneTap;

  /// The map has been laid out; [mapController] can be used from now on.
  final VoidCallback? onMapReady;

  /// The user moved or zoomed the map.
  final VoidCallback? onUserGesture;
  final LatLng initialCenter;

  /// `false` in tests: no tile layer, no network.
  final bool showTiles;

  @override
  Widget build(BuildContext context) {
    final selectedColor = Theme.of(context).colorScheme.primary;
    return FlutterMap(
      mapController: mapController,
      options: MapOptions(
        initialCenter: initialCenter,
        initialZoom: 12,
        onTap: onMapTap == null ? null : (_, point) => onMapTap!(point),
        onMapReady: onMapReady,
        onPositionChanged: onUserGesture == null
            ? null
            : (_, hasGesture) {
                if (hasGesture) onUserGesture!();
              },
      ),
      children: [
        // German OSM mirror instead of tile.openstreetmap.org: the *.org
        // domain is blocked by DNS on some networks. No API key needed.
        if (showTiles)
          TileLayer(urlTemplate: 'https://tile.openstreetmap.de/{z}/{x}/{y}.png', userAgentPackageName: 'aidaisy.ai'),
        CircleLayer(
          circles: [
            for (final zone in zones) _zoneCircle(zone, selectedColor),
            if (draft case final draft?) _draftCircle(draft),
          ],
        ),
        if (routeLines.isNotEmpty)
          PolylineLayer(
            polylines: [
              for (final line in routeLines)
                Polyline(
                  points: [line.from, line.to],
                  strokeWidth: 3,
                  color: selectedColor.withValues(alpha: 0.6),
                  pattern: _routePattern,
                ),
            ],
          ),
        MarkerLayer(
          markers: [
            for (final zone in zones) _zoneMarker(zone, selectedColor),
            if (draft case final draft?) _draftMarker(draft),
            if (myLocation case final location?) _myLocationMarker(location),
          ],
        ),
        // Its Row doesn't wrap: scale it down on narrow screens and large
        // text instead of overflowing.
        const Align(
          alignment: Alignment.bottomRight,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SimpleAttributionWidget(source: Text('OpenStreetMap contributors')),
          ),
        ),
      ],
    );
  }

  Color _colorOf(GeofenceZone zone, Color selectedColor) {
    if (unregisteredZoneIds.contains(zone.id)) return _unregisteredColor;
    if (zone.id == selectedZoneId) return selectedColor;
    return _zoneColor;
  }

  CircleMarker _zoneCircle(GeofenceZone zone, Color selectedColor) {
    final color = _colorOf(zone, selectedColor);
    return CircleMarker(
      point: zone.center,
      radius: zone.radiusMeters,
      useRadiusInMeter: true,
      color: color.withValues(alpha: 0.2),
      borderColor: color,
      borderStrokeWidth: zone.id == selectedZoneId ? 4 : 2,
    );
  }

  CircleMarker _draftCircle(ZoneDraft draft) => CircleMarker(
    point: draft.center,
    radius: draft.radiusMeters,
    useRadiusInMeter: true,
    color: _draftColor.withValues(alpha: 0.2),
    borderColor: _draftColor,
    borderStrokeWidth: 3,
  );

  Marker _zoneMarker(GeofenceZone zone, Color selectedColor) {
    final selected = zone.id == selectedZoneId;
    final onTap = onZoneTap;
    return Marker(
      key: ValueKey('zone-marker-${zone.id}'),
      point: zone.center,
      width: 140,
      height: 64,
      alignment: Alignment.topCenter,
      child: Semantics(
        button: onTap != null,
        label: 'Зона «${zone.name}»',
        selected: selected,
        excludeSemantics: true,
        // No recognizer without a callback, so the tap reaches the map.
        child: GestureDetector(
          onTap: onTap == null ? null : () => onTap(zone),
          child: _MarkerLabel(
            text: zone.name,
            icon: Icons.place,
            color: _colorOf(zone, selectedColor),
            emphasized: selected,
          ),
        ),
      ),
    );
  }

  Marker _draftMarker(ZoneDraft draft) => Marker(
    key: const ValueKey('draft-marker'),
    point: draft.center,
    width: 140,
    height: 64,
    alignment: Alignment.topCenter,
    child: const _MarkerLabel(text: 'Новая зона', icon: Icons.add_location_alt, color: _draftColor, emphasized: true),
  );

  Marker _myLocationMarker(LatLng location) => Marker(
    point: location,
    width: 18,
    height: 18,
    child: Semantics(
      label: 'Моё местоположение',
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blueAccent,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 3),
        ),
      ),
    ),
  );
}

/// Rounded label above a pin; the pin tip sits on the zone center.
class _MarkerLabel extends StatelessWidget {
  const _MarkerLabel({required this.text, required this.icon, required this.color, required this.emphasized});

  final String text;
  final IconData icon;
  final Color color;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Flexible: a large text scale shrinks the label, not the pin.
        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color, width: emphasized ? 2 : 1),
            ),
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.black87),
            ),
          ),
        ),
        Icon(icon, color: color, size: 32),
      ],
    );
  }
}
