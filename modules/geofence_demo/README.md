# geofence_demo

Hidden geofence demo: named zones, routes between zones, event journal and background
notifications (native_geofence + flutter_local_notifications). Ported 1:1 from the standalone
`geofence_demo` project (commit `85b231a`), controllers stay on `ChangeNotifier`.

- Enabled only with `--dart-define=GEOFENCE_DEMO=true` (`FeatureFlags.geofenceDemo` in `common_base`):
  Account options button, `/geofenceDemo` route and the background callback guard.
- Android background geofencing works in **debug/profile** builds only (receivers and
  `ACCESS_BACKGROUND_LOCATION` live in the debug/profile manifests).
- iOS: region monitoring, no `UIBackgroundModes: location`. The two location purpose strings
  are in `ios/Runner/Info.plist` for every build (the plugins are always linked); without the
  flag nothing requests location. `ios/Podfile` enables `PERMISSION_LOCATION` /
  `PERMISSION_NOTIFICATIONS` for `permission_handler_apple`. `AppDelegate` registers only
  `flutter_local_notifications` and `shared_preferences` in the headless engine of the
  background callback — a plugin the callback starts using must be added there.

## Running the demo build

```sh
# Local, from the daisy_ai root
fvm flutter run --dart-define-from-file=secrets.json --dart-define=GEOFENCE_DEMO=true

# IPA (never put GEOFENCE_DEMO into the env file: build_ipa.sh fails on it)
FLUTTER_BIN="fvm flutter" ./scripts/build_ipa.sh --geofence-demo --obfuscate
```

TestFlight: run the «iOS → TestFlight» workflow manually (`workflow_dispatch`) with
`geofence_demo` checked. Internal testers only. The build gets the regular version and build
number, no `v*` tag, artifact name ends with `-geofence-demo`. Pushes to `release/**` are
always built without the flag. `build_ipa.sh` checks the binary for
`FeatureFlags.geofenceDemoMarker` in both directions before any upload: a demo build without
the marker or a regular build with it fails.

- Manual device checklist: [MANUAL_TESTING.md](MANUAL_TESTING.md).
