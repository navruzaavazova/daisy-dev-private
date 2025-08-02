import 'package:auth/auth.dart' as auth;
import 'package:main/main.dart' as main;
import 'package:work_study/work_study.dart' as work;
import 'package:family_relationships/family_relationships.dart' as family;
import 'package:account/account.dart' as account;
import 'package:flutter/material.dart';

class AppLocalizations {
  const AppLocalizations._();

  static final List<LocalizationsDelegate> delegates = [
    ...auth.L10n.localizationsDelegates,
    ...main.L10n.localizationsDelegates,
    ...work.L10n.localizationsDelegates,
    ...family.L10n.localizationsDelegates,
    ...account.L10n.localizationsDelegates,
  ];

  static const List<Locale> supportedLocales = [
    ...auth.L10n.supportedLocales,
    ...main.L10n.supportedLocales,
    ...work.L10n.supportedLocales,
    ...family.L10n.supportedLocales,
    ...account.L10n.supportedLocales
  ];
}
