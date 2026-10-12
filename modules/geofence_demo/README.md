# geofence_demo

Hidden geofence demo: named zones, routes between zones, event journal and background
notifications (native_geofence + flutter_local_notifications). Ported 1:1 from the standalone
`geofence_demo` project (commit `85b231a`), controllers stay on `ChangeNotifier`.

- Enabled only with `--dart-define=GEOFENCE_DEMO=true` (`FeatureFlags.geofenceDemo` in `common_base`):
  Account options button, `/geofenceDemo` route and the background callback guard.
- Android background geofencing works in **debug/profile** builds only (receivers and
  `ACCESS_BACKGROUND_LOCATION` live in the debug/profile manifests). iOS is not prepared yet.
- Manual device checklist: [MANUAL_TESTING.md](MANUAL_TESTING.md).
