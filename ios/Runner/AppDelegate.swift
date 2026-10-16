import Flutter
import UIKit
import FirebaseCore
import FirebaseMessaging
import flutter_local_notifications
import native_geofence
import shared_preferences_foundation

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    FirebaseApp.configure()
    // Used by plugin: native_geofence (register() fatalErrors without it, even when GEOFENCE_DEMO is off).
    // Headless engine for geofence callbacks: register only what onGeofenceEvent needs.
    // Not GeneratedPluginRegistrant: it would re-instantiate Firebase plugins on every event.
    // A plugin the callback starts using later must be added here, otherwise it throws
    // MissingPluginException in background only.
    NativeGeofencePlugin.setPluginRegistrantCallback { registry in
      if let registrar = registry.registrar(forPlugin: "FlutterLocalNotificationsPlugin") {
        FlutterLocalNotificationsPlugin.register(with: registrar)
      }
      if let registrar = registry.registrar(forPlugin: "SharedPreferencesPlugin") {
        SharedPreferencesPlugin.register(with: registrar)
      }
    }
    GeneratedPluginRegistrant.register(with: self)

    if let registrar = registrar(forPlugin: "ActivityRingsChannel") {
      ActivityRingsChannel.register(with: registrar)
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
