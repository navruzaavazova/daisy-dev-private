// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:account/account.dart' as _i2;
import 'package:actions/actions.dart' as _i4;
import 'package:auth/auth.dart' as _i14;
import 'package:auto_route/auto_route.dart' as _i46;
import 'package:calendars/calendars.dart' as _i16;
import 'package:family_relationships/family_relationships.dart' as _i22;
import 'package:flutter/material.dart' as _i47;
import 'package:health_sports/health_sports.dart' as _i8;
import 'package:navigation/wrappers/account_options_screen_wrapper.dart' as _i1;
import 'package:navigation/wrappers/activities_screen_wrapper.dart' as _i3;
import 'package:navigation/wrappers/add_event_screen_wrapper.dart' as _i5;
import 'package:navigation/wrappers/auth_wrappers/email_sent_screen_wrapper.dart'
    as _i10;
import 'package:navigation/wrappers/auth_wrappers/forgot_password_screen_wrapper.dart'
    as _i13;
import 'package:navigation/wrappers/auth_wrappers/reset_password_screen_wrapper.dart'
    as _i33;
import 'package:navigation/wrappers/auth_wrappers/sign_in_screen_wrapper.dart'
    as _i34;
import 'package:navigation/wrappers/auth_wrappers/sign_up_screen_wrapper.dart'
    as _i35;
import 'package:navigation/wrappers/auth_wrappers/start_screen_wrapper.dart'
    as _i37;
import 'package:navigation/wrappers/auth_wrappers/verify_otp_screen_wrapper.dart'
    as _i42;
import 'package:navigation/wrappers/calendar_screen_wrapper.dart' as _i6;
import 'package:navigation/wrappers/create_health_record_screen_wrapper.dart'
    as _i7;
import 'package:navigation/wrappers/edit_profile_screen_wrapper.dart' as _i9;
import 'package:navigation/wrappers/events_screen_wrapper.dart' as _i11;
import 'package:navigation/wrappers/family_screen_wrapper.dart' as _i12;
import 'package:navigation/wrappers/google_calendar_screen_wrapper.dart'
    as _i15;
import 'package:navigation/wrappers/health_provider_screen_wrapper.dart'
    as _i17;
import 'package:navigation/wrappers/health_records_screen_wrapper.dart' as _i18;
import 'package:navigation/wrappers/health_screen_wrapper.dart' as _i19;
import 'package:navigation/wrappers/home_screen_wrapper.dart' as _i20;
import 'package:navigation/wrappers/interactions_screen_wrapper.dart' as _i21;
import 'package:navigation/wrappers/leisure_activity_screen_wrapper.dart'
    as _i23;
import 'package:navigation/wrappers/leisure_screen_wrapper.dart' as _i24;
import 'package:navigation/wrappers/money_screen_wrapper.dart' as _i27;
import 'package:navigation/wrappers/money_transaction_screen_wrapper.dart'
    as _i28;
import 'package:navigation/wrappers/money_upcoming_screen_wrapper.dart' as _i29;
import 'package:navigation/wrappers/onboarding_wrappers/list_screen_wrapper.dart'
    as _i25;
import 'package:navigation/wrappers/onboarding_wrappers/mic_access_screen_wrapper.dart'
    as _i26;
import 'package:navigation/wrappers/onboarding_wrappers/terms_policy_screen_wrapper.dart'
    as _i40;
import 'package:navigation/wrappers/onboarding_wrappers/video_screen_wrapper.dart'
    as _i43;
import 'package:navigation/wrappers/onboarding_wrappers/welcome_screen_wrapper.dart'
    as _i44;
import 'package:navigation/wrappers/payment_result_screen_wrapper.dart' as _i30;
import 'package:navigation/wrappers/report_screen_wrapper.dart' as _i31;
import 'package:navigation/wrappers/splash_screen_wrapper.dart' as _i36;
import 'package:navigation/wrappers/subscription_status_screen_wrapper.dart'
    as _i38;
import 'package:navigation/wrappers/upgrade_plan_screen_wrapper.dart' as _i41;
import 'package:navigation/wrappers/work_study_screen_wrapper.dart' as _i45;
import 'package:reports/reports.dart' as _i32;
import 'package:subscription/subscription.dart' as _i39;

/// generated route for
/// [_i1.AccountOptionsScreenWrapper]
class AccountOptionsScreenRoute
    extends _i46.PageRouteInfo<AccountOptionsScreenRouteArgs> {
  AccountOptionsScreenRoute({
    _i47.Key? key,
    _i2.ProfileDiModule module = const _i2.ProfileDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          AccountOptionsScreenRoute.name,
          args: AccountOptionsScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'AccountOptionsScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AccountOptionsScreenRouteArgs>(
        orElse: () => const AccountOptionsScreenRouteArgs(),
      );
      return _i1.AccountOptionsScreenWrapper(
        key: args.key,
        module: args.module,
      );
    },
  );
}

class AccountOptionsScreenRouteArgs {
  const AccountOptionsScreenRouteArgs({
    this.key,
    this.module = const _i2.ProfileDiModule(),
  });

  final _i47.Key? key;

  final _i2.ProfileDiModule module;

  @override
  String toString() {
    return 'AccountOptionsScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AccountOptionsScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i3.ActivitiesScreenWrapper]
class ActivitiesScreenRoute
    extends _i46.PageRouteInfo<ActivitiesScreenRouteArgs> {
  ActivitiesScreenRoute({
    required int categoryId,
    required String categoryName,
    _i4.ActivitiesDiModule module = const _i4.ActivitiesDiModule(),
    _i47.Key? key,
    List<_i46.PageRouteInfo>? children,
  }) : super(
          ActivitiesScreenRoute.name,
          args: ActivitiesScreenRouteArgs(
            categoryId: categoryId,
            categoryName: categoryName,
            module: module,
            key: key,
          ),
          initialChildren: children,
        );

  static const String name = 'ActivitiesScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ActivitiesScreenRouteArgs>();
      return _i3.ActivitiesScreenWrapper(
        categoryId: args.categoryId,
        categoryName: args.categoryName,
        module: args.module,
        key: args.key,
      );
    },
  );
}

class ActivitiesScreenRouteArgs {
  const ActivitiesScreenRouteArgs({
    required this.categoryId,
    required this.categoryName,
    this.module = const _i4.ActivitiesDiModule(),
    this.key,
  });

  final int categoryId;

  final String categoryName;

  final _i4.ActivitiesDiModule module;

  final _i47.Key? key;

  @override
  String toString() {
    return 'ActivitiesScreenRouteArgs{categoryId: $categoryId, categoryName: $categoryName, module: $module, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ActivitiesScreenRouteArgs) return false;
    return categoryId == other.categoryId &&
        categoryName == other.categoryName &&
        module == other.module &&
        key == other.key;
  }

  @override
  int get hashCode =>
      categoryId.hashCode ^
      categoryName.hashCode ^
      module.hashCode ^
      key.hashCode;
}

/// generated route for
/// [_i5.AddEventScreenWrapper]
class AddEventScreenRoute extends _i46.PageRouteInfo<AddEventScreenRouteArgs> {
  AddEventScreenRoute({
    required int categoryId,
    _i4.EventsDiModule module = const _i4.EventsDiModule(),
    _i47.Key? key,
    List<_i46.PageRouteInfo>? children,
  }) : super(
          AddEventScreenRoute.name,
          args: AddEventScreenRouteArgs(
            categoryId: categoryId,
            module: module,
            key: key,
          ),
          initialChildren: children,
        );

  static const String name = 'AddEventScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddEventScreenRouteArgs>();
      return _i5.AddEventScreenWrapper(
        categoryId: args.categoryId,
        module: args.module,
        key: args.key,
      );
    },
  );
}

class AddEventScreenRouteArgs {
  const AddEventScreenRouteArgs({
    required this.categoryId,
    this.module = const _i4.EventsDiModule(),
    this.key,
  });

  final int categoryId;

  final _i4.EventsDiModule module;

  final _i47.Key? key;

  @override
  String toString() {
    return 'AddEventScreenRouteArgs{categoryId: $categoryId, module: $module, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AddEventScreenRouteArgs) return false;
    return categoryId == other.categoryId &&
        module == other.module &&
        key == other.key;
  }

  @override
  int get hashCode => categoryId.hashCode ^ module.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i6.CalendarScreenWrapper]
class CalendarScreenRoute extends _i46.PageRouteInfo<void> {
  const CalendarScreenRoute({List<_i46.PageRouteInfo>? children})
      : super(CalendarScreenRoute.name, initialChildren: children);

  static const String name = 'CalendarScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      return const _i6.CalendarScreenWrapper();
    },
  );
}

/// generated route for
/// [_i7.CreateHealthRecordScreenWrapper]
class CreateHealthRecordScreenRoute
    extends _i46.PageRouteInfo<CreateHealthRecordScreenRouteArgs> {
  CreateHealthRecordScreenRoute({
    _i47.Key? key,
    _i8.HealthRecordDiModule module = const _i8.HealthRecordDiModule(),
    required int activityId,
    List<_i46.PageRouteInfo>? children,
  }) : super(
          CreateHealthRecordScreenRoute.name,
          args: CreateHealthRecordScreenRouteArgs(
            key: key,
            module: module,
            activityId: activityId,
          ),
          initialChildren: children,
        );

  static const String name = 'CreateHealthRecordScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreateHealthRecordScreenRouteArgs>();
      return _i7.CreateHealthRecordScreenWrapper(
        key: args.key,
        module: args.module,
        activityId: args.activityId,
      );
    },
  );
}

class CreateHealthRecordScreenRouteArgs {
  const CreateHealthRecordScreenRouteArgs({
    this.key,
    this.module = const _i8.HealthRecordDiModule(),
    required this.activityId,
  });

  final _i47.Key? key;

  final _i8.HealthRecordDiModule module;

  final int activityId;

  @override
  String toString() {
    return 'CreateHealthRecordScreenRouteArgs{key: $key, module: $module, activityId: $activityId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CreateHealthRecordScreenRouteArgs) return false;
    return key == other.key &&
        module == other.module &&
        activityId == other.activityId;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode ^ activityId.hashCode;
}

/// generated route for
/// [_i9.EditProfileScreenWrapper]
class EditProfileScreenRoute
    extends _i46.PageRouteInfo<EditProfileScreenRouteArgs> {
  EditProfileScreenRoute({
    _i47.Key? key,
    _i2.ProfileDiModule module = const _i2.ProfileDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          EditProfileScreenRoute.name,
          args: EditProfileScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'EditProfileScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EditProfileScreenRouteArgs>(
        orElse: () => const EditProfileScreenRouteArgs(),
      );
      return _i9.EditProfileScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class EditProfileScreenRouteArgs {
  const EditProfileScreenRouteArgs({
    this.key,
    this.module = const _i2.ProfileDiModule(),
  });

  final _i47.Key? key;

  final _i2.ProfileDiModule module;

  @override
  String toString() {
    return 'EditProfileScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EditProfileScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i10.EmailSentScreenWrapper]
class EmailSentScreenRoute extends _i46.PageRouteInfo<void> {
  const EmailSentScreenRoute({List<_i46.PageRouteInfo>? children})
      : super(EmailSentScreenRoute.name, initialChildren: children);

  static const String name = 'EmailSentScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      return const _i10.EmailSentScreenWrapper();
    },
  );
}

/// generated route for
/// [_i11.EventsScreenWrapper]
class EventsScreenRoute extends _i46.PageRouteInfo<EventsScreenRouteArgs> {
  EventsScreenRoute({
    required int categoryId,
    required String categoryName,
    _i47.Key? key,
    _i4.EventsDiModule module = const _i4.EventsDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          EventsScreenRoute.name,
          args: EventsScreenRouteArgs(
            categoryId: categoryId,
            categoryName: categoryName,
            key: key,
            module: module,
          ),
          initialChildren: children,
        );

  static const String name = 'EventsScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EventsScreenRouteArgs>();
      return _i11.EventsScreenWrapper(
        categoryId: args.categoryId,
        categoryName: args.categoryName,
        key: args.key,
        module: args.module,
      );
    },
  );
}

class EventsScreenRouteArgs {
  const EventsScreenRouteArgs({
    required this.categoryId,
    required this.categoryName,
    this.key,
    this.module = const _i4.EventsDiModule(),
  });

  final int categoryId;

  final String categoryName;

  final _i47.Key? key;

  final _i4.EventsDiModule module;

  @override
  String toString() {
    return 'EventsScreenRouteArgs{categoryId: $categoryId, categoryName: $categoryName, key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EventsScreenRouteArgs) return false;
    return categoryId == other.categoryId &&
        categoryName == other.categoryName &&
        key == other.key &&
        module == other.module;
  }

  @override
  int get hashCode =>
      categoryId.hashCode ^
      categoryName.hashCode ^
      key.hashCode ^
      module.hashCode;
}

/// generated route for
/// [_i12.FamilyScreenWrapper]
class FamilyScreenRoute extends _i46.PageRouteInfo<void> {
  const FamilyScreenRoute({List<_i46.PageRouteInfo>? children})
      : super(FamilyScreenRoute.name, initialChildren: children);

  static const String name = 'FamilyScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      return const _i12.FamilyScreenWrapper();
    },
  );
}

/// generated route for
/// [_i13.ForgotPasswordScreenWrapper]
class ForgotPasswordScreenRoute
    extends _i46.PageRouteInfo<ForgotPasswordScreenRouteArgs> {
  ForgotPasswordScreenRoute({
    _i47.Key? key,
    _i14.ForgotPasswordDiModule module = const _i14.ForgotPasswordDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          ForgotPasswordScreenRoute.name,
          args: ForgotPasswordScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'ForgotPasswordScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ForgotPasswordScreenRouteArgs>(
        orElse: () => const ForgotPasswordScreenRouteArgs(),
      );
      return _i13.ForgotPasswordScreenWrapper(
        key: args.key,
        module: args.module,
      );
    },
  );
}

class ForgotPasswordScreenRouteArgs {
  const ForgotPasswordScreenRouteArgs({
    this.key,
    this.module = const _i14.ForgotPasswordDiModule(),
  });

  final _i47.Key? key;

  final _i14.ForgotPasswordDiModule module;

  @override
  String toString() {
    return 'ForgotPasswordScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ForgotPasswordScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i15.GoogleCalendarScreenWrapper]
class GoogleCalendarScreenRoute
    extends _i46.PageRouteInfo<GoogleCalendarScreenRouteArgs> {
  GoogleCalendarScreenRoute({
    _i47.Key? key,
    _i16.GoogleCalendarDiModule module = const _i16.GoogleCalendarDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          GoogleCalendarScreenRoute.name,
          args: GoogleCalendarScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'GoogleCalendarScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GoogleCalendarScreenRouteArgs>(
        orElse: () => const GoogleCalendarScreenRouteArgs(),
      );
      return _i15.GoogleCalendarScreenWrapper(
        key: args.key,
        module: args.module,
      );
    },
  );
}

class GoogleCalendarScreenRouteArgs {
  const GoogleCalendarScreenRouteArgs({
    this.key,
    this.module = const _i16.GoogleCalendarDiModule(),
  });

  final _i47.Key? key;

  final _i16.GoogleCalendarDiModule module;

  @override
  String toString() {
    return 'GoogleCalendarScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GoogleCalendarScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i17.HealthProviderScreenWrapper]
class HealthProviderScreenRoute
    extends _i46.PageRouteInfo<HealthProviderScreenRouteArgs> {
  HealthProviderScreenRoute({
    _i47.Key? key,
    _i8.HealthProviderDiModule module = const _i8.HealthProviderDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          HealthProviderScreenRoute.name,
          args: HealthProviderScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'HealthProviderScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HealthProviderScreenRouteArgs>(
        orElse: () => const HealthProviderScreenRouteArgs(),
      );
      return _i17.HealthProviderScreenWrapper(
        key: args.key,
        module: args.module,
      );
    },
  );
}

class HealthProviderScreenRouteArgs {
  const HealthProviderScreenRouteArgs({
    this.key,
    this.module = const _i8.HealthProviderDiModule(),
  });

  final _i47.Key? key;

  final _i8.HealthProviderDiModule module;

  @override
  String toString() {
    return 'HealthProviderScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HealthProviderScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i18.HealthRecordsScreenWrapper]
class HealthRecordsScreenRoute
    extends _i46.PageRouteInfo<HealthRecordsScreenRouteArgs> {
  HealthRecordsScreenRoute({
    required int user,
    required int activityId,
    _i47.Key? key,
    _i8.HealthRecordDiModule module = const _i8.HealthRecordDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          HealthRecordsScreenRoute.name,
          args: HealthRecordsScreenRouteArgs(
            user: user,
            activityId: activityId,
            key: key,
            module: module,
          ),
          initialChildren: children,
        );

  static const String name = 'HealthRecordsScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HealthRecordsScreenRouteArgs>();
      return _i18.HealthRecordsScreenWrapper(
        user: args.user,
        activityId: args.activityId,
        key: args.key,
        module: args.module,
      );
    },
  );
}

class HealthRecordsScreenRouteArgs {
  const HealthRecordsScreenRouteArgs({
    required this.user,
    required this.activityId,
    this.key,
    this.module = const _i8.HealthRecordDiModule(),
  });

  final int user;

  final int activityId;

  final _i47.Key? key;

  final _i8.HealthRecordDiModule module;

  @override
  String toString() {
    return 'HealthRecordsScreenRouteArgs{user: $user, activityId: $activityId, key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HealthRecordsScreenRouteArgs) return false;
    return user == other.user &&
        activityId == other.activityId &&
        key == other.key &&
        module == other.module;
  }

  @override
  int get hashCode =>
      user.hashCode ^ activityId.hashCode ^ key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i19.HealthScreenWrapper]
class HealthScreenRoute extends _i46.PageRouteInfo<HealthScreenRouteArgs> {
  HealthScreenRoute({
    _i47.Key? key,
    _i8.AppleHealthDiModule module = const _i8.AppleHealthDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          HealthScreenRoute.name,
          args: HealthScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'HealthScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HealthScreenRouteArgs>(
        orElse: () => const HealthScreenRouteArgs(),
      );
      return _i19.HealthScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class HealthScreenRouteArgs {
  const HealthScreenRouteArgs({
    this.key,
    this.module = const _i8.AppleHealthDiModule(),
  });

  final _i47.Key? key;

  final _i8.AppleHealthDiModule module;

  @override
  String toString() {
    return 'HealthScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HealthScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i20.HomeScreenWrapper]
class HomeScreenRoute extends _i46.PageRouteInfo<HomeScreenRouteArgs> {
  HomeScreenRoute({
    _i47.Key? key,
    required bool skipVerify,
    List<_i46.PageRouteInfo>? children,
  }) : super(
          HomeScreenRoute.name,
          args: HomeScreenRouteArgs(key: key, skipVerify: skipVerify),
          initialChildren: children,
        );

  static const String name = 'HomeScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HomeScreenRouteArgs>();
      return _i20.HomeScreenWrapper(key: args.key, skipVerify: args.skipVerify);
    },
  );
}

class HomeScreenRouteArgs {
  const HomeScreenRouteArgs({this.key, required this.skipVerify});

  final _i47.Key? key;

  final bool skipVerify;

  @override
  String toString() {
    return 'HomeScreenRouteArgs{key: $key, skipVerify: $skipVerify}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HomeScreenRouteArgs) return false;
    return key == other.key && skipVerify == other.skipVerify;
  }

  @override
  int get hashCode => key.hashCode ^ skipVerify.hashCode;
}

/// generated route for
/// [_i21.InteractionsScreenWrapper]
class InteractionsScreenRoute
    extends _i46.PageRouteInfo<InteractionsScreenRouteArgs> {
  InteractionsScreenRoute({
    _i47.Key? key,
    _i22.InteractionsDiModule module = const _i22.InteractionsDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          InteractionsScreenRoute.name,
          args: InteractionsScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'InteractionsScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InteractionsScreenRouteArgs>(
        orElse: () => const InteractionsScreenRouteArgs(),
      );
      return _i21.InteractionsScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class InteractionsScreenRouteArgs {
  const InteractionsScreenRouteArgs({
    this.key,
    this.module = const _i22.InteractionsDiModule(),
  });

  final _i47.Key? key;

  final _i22.InteractionsDiModule module;

  @override
  String toString() {
    return 'InteractionsScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InteractionsScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i23.LeisureActivityScreenWrapper]
class LeisureActivityScreenRoute extends _i46.PageRouteInfo<void> {
  const LeisureActivityScreenRoute({List<_i46.PageRouteInfo>? children})
      : super(LeisureActivityScreenRoute.name, initialChildren: children);

  static const String name = 'LeisureActivityScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      return const _i23.LeisureActivityScreenWrapper();
    },
  );
}

/// generated route for
/// [_i24.LeisureScreenWrapper]
class LeisureScreenRoute extends _i46.PageRouteInfo<void> {
  const LeisureScreenRoute({List<_i46.PageRouteInfo>? children})
      : super(LeisureScreenRoute.name, initialChildren: children);

  static const String name = 'LeisureScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      return const _i24.LeisureScreenWrapper();
    },
  );
}

/// generated route for
/// [_i25.ListScreenWrapper]
class ListScreenRoute extends _i46.PageRouteInfo<void> {
  const ListScreenRoute({List<_i46.PageRouteInfo>? children})
      : super(ListScreenRoute.name, initialChildren: children);

  static const String name = 'ListScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      return const _i25.ListScreenWrapper();
    },
  );
}

/// generated route for
/// [_i26.MicAccessScreenWrapper]
class MicAccessScreenRoute extends _i46.PageRouteInfo<void> {
  const MicAccessScreenRoute({List<_i46.PageRouteInfo>? children})
      : super(MicAccessScreenRoute.name, initialChildren: children);

  static const String name = 'MicAccessScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      return const _i26.MicAccessScreenWrapper();
    },
  );
}

/// generated route for
/// [_i27.MoneyScreenWrapper]
class MoneyScreenRoute extends _i46.PageRouteInfo<void> {
  const MoneyScreenRoute({List<_i46.PageRouteInfo>? children})
      : super(MoneyScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      return const _i27.MoneyScreenWrapper();
    },
  );
}

/// generated route for
/// [_i28.MoneyTransactionScreenWrapper]
class MoneyTransactionScreenRoute extends _i46.PageRouteInfo<void> {
  const MoneyTransactionScreenRoute({List<_i46.PageRouteInfo>? children})
      : super(MoneyTransactionScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyTransactionScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      return const _i28.MoneyTransactionScreenWrapper();
    },
  );
}

/// generated route for
/// [_i29.MoneyUpcomingScreenWrapper]
class MoneyUpcomingScreenRoute extends _i46.PageRouteInfo<void> {
  const MoneyUpcomingScreenRoute({List<_i46.PageRouteInfo>? children})
      : super(MoneyUpcomingScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyUpcomingScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      return const _i29.MoneyUpcomingScreenWrapper();
    },
  );
}

/// generated route for
/// [_i30.PaymentResultScreenWrapper]
class PaymentResultScreenRoute
    extends _i46.PageRouteInfo<PaymentResultScreenRouteArgs> {
  PaymentResultScreenRoute({
    _i47.Key? key,
    required bool isSuccess,
    List<_i46.PageRouteInfo>? children,
  }) : super(
          PaymentResultScreenRoute.name,
          args: PaymentResultScreenRouteArgs(key: key, isSuccess: isSuccess),
          initialChildren: children,
        );

  static const String name = 'PaymentResultScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentResultScreenRouteArgs>();
      return _i30.PaymentResultScreenWrapper(
        key: args.key,
        isSuccess: args.isSuccess,
      );
    },
  );
}

class PaymentResultScreenRouteArgs {
  const PaymentResultScreenRouteArgs({this.key, required this.isSuccess});

  final _i47.Key? key;

  final bool isSuccess;

  @override
  String toString() {
    return 'PaymentResultScreenRouteArgs{key: $key, isSuccess: $isSuccess}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PaymentResultScreenRouteArgs) return false;
    return key == other.key && isSuccess == other.isSuccess;
  }

  @override
  int get hashCode => key.hashCode ^ isSuccess.hashCode;
}

/// generated route for
/// [_i31.ReportScreenWrapper]
class ReportScreenRoute extends _i46.PageRouteInfo<ReportScreenRouteArgs> {
  ReportScreenRoute({
    _i47.Key? key,
    _i32.ReportsDiModule module = const _i32.ReportsDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          ReportScreenRoute.name,
          args: ReportScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'ReportScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ReportScreenRouteArgs>(
        orElse: () => const ReportScreenRouteArgs(),
      );
      return _i31.ReportScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class ReportScreenRouteArgs {
  const ReportScreenRouteArgs({
    this.key,
    this.module = const _i32.ReportsDiModule(),
  });

  final _i47.Key? key;

  final _i32.ReportsDiModule module;

  @override
  String toString() {
    return 'ReportScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ReportScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i33.ResetPasswordScreenWrapper]
class ResetPasswordScreenRoute
    extends _i46.PageRouteInfo<ResetPasswordScreenRouteArgs> {
  ResetPasswordScreenRoute({
    _i47.Key? key,
    required String email,
    required String otp,
    _i14.ForgotPasswordDiModule module = const _i14.ForgotPasswordDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          ResetPasswordScreenRoute.name,
          args: ResetPasswordScreenRouteArgs(
            key: key,
            email: email,
            otp: otp,
            module: module,
          ),
          initialChildren: children,
        );

  static const String name = 'ResetPasswordScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResetPasswordScreenRouteArgs>();
      return _i33.ResetPasswordScreenWrapper(
        key: args.key,
        email: args.email,
        otp: args.otp,
        module: args.module,
      );
    },
  );
}

class ResetPasswordScreenRouteArgs {
  const ResetPasswordScreenRouteArgs({
    this.key,
    required this.email,
    required this.otp,
    this.module = const _i14.ForgotPasswordDiModule(),
  });

  final _i47.Key? key;

  final String email;

  final String otp;

  final _i14.ForgotPasswordDiModule module;

  @override
  String toString() {
    return 'ResetPasswordScreenRouteArgs{key: $key, email: $email, otp: $otp, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ResetPasswordScreenRouteArgs) return false;
    return key == other.key &&
        email == other.email &&
        otp == other.otp &&
        module == other.module;
  }

  @override
  int get hashCode =>
      key.hashCode ^ email.hashCode ^ otp.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i34.SignInScreenWrapper]
class SignInScreenRoute extends _i46.PageRouteInfo<SignInScreenRouteArgs> {
  SignInScreenRoute({
    _i47.Key? key,
    _i14.SignInDiModule module = const _i14.SignInDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          SignInScreenRoute.name,
          args: SignInScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SignInScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignInScreenRouteArgs>(
        orElse: () => const SignInScreenRouteArgs(),
      );
      return _i34.SignInScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SignInScreenRouteArgs {
  const SignInScreenRouteArgs({
    this.key,
    this.module = const _i14.SignInDiModule(),
  });

  final _i47.Key? key;

  final _i14.SignInDiModule module;

  @override
  String toString() {
    return 'SignInScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SignInScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i35.SignUpScreenWrapper]
class SignUpScreenRoute extends _i46.PageRouteInfo<SignUpScreenRouteArgs> {
  SignUpScreenRoute({
    _i47.Key? key,
    _i14.SignUpDiModule module = const _i14.SignUpDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          SignUpScreenRoute.name,
          args: SignUpScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SignUpScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignUpScreenRouteArgs>(
        orElse: () => const SignUpScreenRouteArgs(),
      );
      return _i35.SignUpScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SignUpScreenRouteArgs {
  const SignUpScreenRouteArgs({
    this.key,
    this.module = const _i14.SignUpDiModule(),
  });

  final _i47.Key? key;

  final _i14.SignUpDiModule module;

  @override
  String toString() {
    return 'SignUpScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SignUpScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i36.SplashScreenWrapper]
class SplashScreenRoute extends _i46.PageRouteInfo<SplashScreenRouteArgs> {
  SplashScreenRoute({
    _i47.Key? key,
    _i14.SplashDiModule module = const _i14.SplashDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          SplashScreenRoute.name,
          args: SplashScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SplashScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SplashScreenRouteArgs>(
        orElse: () => const SplashScreenRouteArgs(),
      );
      return _i36.SplashScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SplashScreenRouteArgs {
  const SplashScreenRouteArgs({
    this.key,
    this.module = const _i14.SplashDiModule(),
  });

  final _i47.Key? key;

  final _i14.SplashDiModule module;

  @override
  String toString() {
    return 'SplashScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SplashScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i37.StartScreenWrapper]
class StartScreenRoute extends _i46.PageRouteInfo<void> {
  const StartScreenRoute({List<_i46.PageRouteInfo>? children})
      : super(StartScreenRoute.name, initialChildren: children);

  static const String name = 'StartScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      return const _i37.StartScreenWrapper();
    },
  );
}

/// generated route for
/// [_i38.SubscriptionStatusScreenWrapper]
class SubscriptionStatusScreenRoute
    extends _i46.PageRouteInfo<SubscriptionStatusScreenRouteArgs> {
  SubscriptionStatusScreenRoute({
    _i47.Key? key,
    _i39.SubscriptionStatusDiModule module =
        const _i39.SubscriptionStatusDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          SubscriptionStatusScreenRoute.name,
          args: SubscriptionStatusScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SubscriptionStatusScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SubscriptionStatusScreenRouteArgs>(
        orElse: () => const SubscriptionStatusScreenRouteArgs(),
      );
      return _i38.SubscriptionStatusScreenWrapper(
        key: args.key,
        module: args.module,
      );
    },
  );
}

class SubscriptionStatusScreenRouteArgs {
  const SubscriptionStatusScreenRouteArgs({
    this.key,
    this.module = const _i39.SubscriptionStatusDiModule(),
  });

  final _i47.Key? key;

  final _i39.SubscriptionStatusDiModule module;

  @override
  String toString() {
    return 'SubscriptionStatusScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SubscriptionStatusScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i40.TermsPolicyScreenWrapper]
class TermsPolicyScreenRoute extends _i46.PageRouteInfo<void> {
  const TermsPolicyScreenRoute({List<_i46.PageRouteInfo>? children})
      : super(TermsPolicyScreenRoute.name, initialChildren: children);

  static const String name = 'TermsPolicyScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      return const _i40.TermsPolicyScreenWrapper();
    },
  );
}

/// generated route for
/// [_i41.UpgradePlanScreenWrapper]
class UpgradePlanScreenRoute
    extends _i46.PageRouteInfo<UpgradePlanScreenRouteArgs> {
  UpgradePlanScreenRoute({
    _i47.Key? key,
    _i39.SubscriptionPlanDiModule module =
        const _i39.SubscriptionPlanDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          UpgradePlanScreenRoute.name,
          args: UpgradePlanScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'UpgradePlanScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<UpgradePlanScreenRouteArgs>(
        orElse: () => const UpgradePlanScreenRouteArgs(),
      );
      return _i41.UpgradePlanScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class UpgradePlanScreenRouteArgs {
  const UpgradePlanScreenRouteArgs({
    this.key,
    this.module = const _i39.SubscriptionPlanDiModule(),
  });

  final _i47.Key? key;

  final _i39.SubscriptionPlanDiModule module;

  @override
  String toString() {
    return 'UpgradePlanScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! UpgradePlanScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i42.VerifyOtpScreenWrapper]
class VerifyOtpScreenRoute
    extends _i46.PageRouteInfo<VerifyOtpScreenRouteArgs> {
  VerifyOtpScreenRoute({
    required String email,
    _i14.ForgotPasswordDiModule module = const _i14.ForgotPasswordDiModule(),
    _i47.Key? key,
    List<_i46.PageRouteInfo>? children,
  }) : super(
          VerifyOtpScreenRoute.name,
          args:
              VerifyOtpScreenRouteArgs(email: email, module: module, key: key),
          initialChildren: children,
        );

  static const String name = 'VerifyOtpScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VerifyOtpScreenRouteArgs>();
      return _i42.VerifyOtpScreenWrapper(
        email: args.email,
        module: args.module,
        key: args.key,
      );
    },
  );
}

class VerifyOtpScreenRouteArgs {
  const VerifyOtpScreenRouteArgs({
    required this.email,
    this.module = const _i14.ForgotPasswordDiModule(),
    this.key,
  });

  final String email;

  final _i14.ForgotPasswordDiModule module;

  final _i47.Key? key;

  @override
  String toString() {
    return 'VerifyOtpScreenRouteArgs{email: $email, module: $module, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! VerifyOtpScreenRouteArgs) return false;
    return email == other.email && module == other.module && key == other.key;
  }

  @override
  int get hashCode => email.hashCode ^ module.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i43.VideoScreenWrapper]
class VideoScreenRoute extends _i46.PageRouteInfo<void> {
  const VideoScreenRoute({List<_i46.PageRouteInfo>? children})
      : super(VideoScreenRoute.name, initialChildren: children);

  static const String name = 'VideoScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      return const _i43.VideoScreenWrapper();
    },
  );
}

/// generated route for
/// [_i44.WelcomeScreenWrapper]
class WelcomeScreenRoute extends _i46.PageRouteInfo<void> {
  const WelcomeScreenRoute({List<_i46.PageRouteInfo>? children})
      : super(WelcomeScreenRoute.name, initialChildren: children);

  static const String name = 'WelcomeScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      return const _i44.WelcomeScreenWrapper();
    },
  );
}

/// generated route for
/// [_i45.WorkStudyScreenWrapper]
class WorkStudyScreenRoute
    extends _i46.PageRouteInfo<WorkStudyScreenRouteArgs> {
  WorkStudyScreenRoute({
    _i47.Key? key,
    _i4.ActivitiesDiModule module = const _i4.ActivitiesDiModule(),
    List<_i46.PageRouteInfo>? children,
  }) : super(
          WorkStudyScreenRoute.name,
          args: WorkStudyScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'WorkStudyScreenRoute';

  static _i46.PageInfo page = _i46.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WorkStudyScreenRouteArgs>(
        orElse: () => const WorkStudyScreenRouteArgs(),
      );
      return _i45.WorkStudyScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class WorkStudyScreenRouteArgs {
  const WorkStudyScreenRouteArgs({
    this.key,
    this.module = const _i4.ActivitiesDiModule(),
  });

  final _i47.Key? key;

  final _i4.ActivitiesDiModule module;

  @override
  String toString() {
    return 'WorkStudyScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WorkStudyScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}
