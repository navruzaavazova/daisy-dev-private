// Flutter imports:
import 'package:flutter/foundation.dart';

// Package imports:
import 'package:device_info_plus/device_info_plus.dart';

Future<bool> isSimulator() async {
  DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      return await deviceInfo.androidInfo
          .then((androidInfo) => !androidInfo.isPhysicalDevice);
    case TargetPlatform.iOS:
      return await deviceInfo.iosInfo
          .then((iOSInfo) => !iOSInfo.isPhysicalDevice);
    default:
      throw (Exception('Not supported OS'));
  }
}
