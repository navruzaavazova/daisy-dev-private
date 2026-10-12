import Flutter
import UIKit
import FirebaseCore
import FirebaseMessaging
import native_geofence

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    FirebaseApp.configure()
    // Used by plugin: native_geofence (register() fatalErrors without it, even when GEOFENCE_DEMO is off).
    NativeGeofencePlugin.setPluginRegistrantCallback { registry in
      GeneratedPluginRegistrant.register(with: registry)
    }
    GeneratedPluginRegistrant.register(with: self)

    if let registrar = registrar(forPlugin: "ActivityRingsChannel") {
      ActivityRingsChannel.register(with: registrar)
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
