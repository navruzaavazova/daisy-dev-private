import 'package:auth/auth.dart' as auth;
import 'package:main/main.dart' as main;
import 'package:work_study/work_study.dart' as work;
import 'package:family_relationships/family_relationships.dart' as family;
import 'package:account/account.dart' as account;
import 'package:health_sports/health_sports.dart' as health;
import 'package:finance/finance.dart' as finance;
import 'package:leisure_relaxation/leisure_relaxation.dart' as leisure;
import 'package:subscription/subscription.dart' as subscription;
import 'package:actions/actions.dart' as actions;
import 'package:common_base/common_base.dart' as common;
import 'package:ai_assistant/ai_assistant.dart' as ai;
import 'package:reports/reports.dart' as report;
import 'package:notification/notification.dart' as notification;
import 'package:flutter/material.dart';

class AppLocalizations {
  const AppLocalizations._();

  static final List<LocalizationsDelegate> delegates = [
    ...auth.L10n.localizationsDelegates,
    ...main.L10n.localizationsDelegates,
    ...work.L10n.localizationsDelegates,
    ...family.L10n.localizationsDelegates,
    ...account.L10n.localizationsDelegates,
    ...health.L10n.localizationsDelegates,
    ...finance.L10n.localizationsDelegates,
    ...leisure.L10n.localizationsDelegates,
    ...subscription.L10n.localizationsDelegates,
    ...actions.L10n.localizationsDelegates,
    ...common.L10n.localizationsDelegates,
    ...ai.L10n.localizationsDelegates,
    ...report.L10n.localizationsDelegates,
    ...notification.L10n.localizationsDelegates,
  ];

  static const List<Locale> supportedLocales = [
    ...auth.L10n.supportedLocales,
    ...main.L10n.supportedLocales,
    ...work.L10n.supportedLocales,
    ...family.L10n.supportedLocales,
    ...account.L10n.supportedLocales,
    ...health.L10n.supportedLocales,
    ...finance.L10n.supportedLocales,
    ...leisure.L10n.supportedLocales,
    ...subscription.L10n.supportedLocales,
    ...actions.L10n.supportedLocales,
    ...common.L10n.supportedLocales,
    ...ai.L10n.supportedLocales,
    ...report.L10n.supportedLocales,
    ...notification.L10n.supportedLocales,
  ];
}
