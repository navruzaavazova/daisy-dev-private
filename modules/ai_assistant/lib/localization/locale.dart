import 'localization.dart';
import 'package:flutter/material.dart';

extension Localization on BuildContext {
  L10n get aiLocale => L10n.of(this);
}
