import 'package:flutter/material.dart';

extension PlatformExtension on BuildContext {
  TargetPlatform getTargetPlatform() {
    return Theme.of(this).platform;
  }
}
