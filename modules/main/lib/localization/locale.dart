import 'localization.dart';
import 'package:flutter/material.dart';

extension Localization on BuildContext {
  L10n get mainLocale => L10n.of(this);
}
