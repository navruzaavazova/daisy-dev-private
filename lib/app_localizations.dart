import 'package:auth/auth.dart' as auth;
import 'package:flutter/material.dart';

class AppLocalizations {
  const AppLocalizations._();

  static final List<LocalizationsDelegate> delegates = [
    ...auth.L10n.localizationsDelegates,
  ];

  static const List<Locale> supportedLocales = auth.L10n.supportedLocales;
}
