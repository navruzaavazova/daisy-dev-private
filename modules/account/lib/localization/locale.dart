
import 'package:account/account.dart';
import 'package:flutter/material.dart';

extension Localization on BuildContext {
  L10n get appLocale => L10n.of(this);
}
