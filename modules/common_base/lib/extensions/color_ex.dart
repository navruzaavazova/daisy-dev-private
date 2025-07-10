import 'package:flutter/material.dart';

extension ColorEx on Color {
  String toHexString() {
    return toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase();
  }

  bool get isBright {
    return computeLuminance() > 0.4;
  }

  ColorFilter get asColorFilter {
    return ColorFilter.mode(
      this,
      BlendMode.srcIn,
    );
  }
}

extension ColorFactory on Color {
  static Color? fromHex(String hexString) {
    final StringBuffer buffer = StringBuffer();

    if (hexString.length == 6 || hexString.length == 7) {
      buffer.write('FF');
    }

    if (hexString.length < 6 || hexString.length > 9) {
      return null;
    }

    buffer.write(hexString.replaceFirst('#', ''));

    return Color(int.parse(buffer.toString(), radix: 16));
  }
}
