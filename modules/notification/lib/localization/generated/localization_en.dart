// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get notifications => 'Notifications';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get groupToday => 'Today';

  @override
  String get groupYesterday => 'Yesterday';

  @override
  String get groupEarlier => 'Earlier';

  @override
  String get noNotificationsYet => 'No notifications yet.';

  @override
  String get notificationsLoadError => 'Couldn\'t load notifications.';

  @override
  String get retry => 'Retry';

  @override
  String get read => 'Read';

  @override
  String get unread => 'Unread';
}
