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
import 'package:auth/auth.dart' as _i13;
import 'package:auto_route/auto_route.dart' as _i36;
import 'package:family_relationships/family_relationships.dart' as _i18;
import 'package:flutter/material.dart' as _i37;
import 'package:health_sports/health_sports.dart' as _i8;
import 'package:navigation/wrappers/account_options_screen_wrapper.dart' as _i1;
import 'package:navigation/wrappers/activities_screen_wrapper.dart' as _i3;
import 'package:navigation/wrappers/add_event_screen_wrapper.dart' as _i5;
import 'package:navigation/wrappers/auth_wrappers/email_sent_screen_wrapper.dart'
    as _i9;
import 'package:navigation/wrappers/auth_wrappers/forgot_password_screen_wrapper.dart'
    as _i12;
import 'package:navigation/wrappers/auth_wrappers/reset_password_screen_wrapper.dart'
    as _i26;
import 'package:navigation/wrappers/auth_wrappers/sign_in_screen_wrapper.dart'
    as _i27;
import 'package:navigation/wrappers/auth_wrappers/sign_up_screen_wrapper.dart'
    as _i28;
import 'package:navigation/wrappers/auth_wrappers/start_screen_wrapper.dart'
    as _i30;
import 'package:navigation/wrappers/auth_wrappers/verify_otp_screen_wrapper.dart'
    as _i34;
import 'package:navigation/wrappers/calendar_screen_wrapper.dart' as _i6;
import 'package:navigation/wrappers/create_health_record_screen_wrapper.dart'
    as _i7;
import 'package:navigation/wrappers/events_screen_wrapper.dart' as _i10;
import 'package:navigation/wrappers/family_screen_wrapper.dart' as _i11;
import 'package:navigation/wrappers/health_records_screen_wrapper.dart' as _i14;
import 'package:navigation/wrappers/health_screen_wrapper.dart' as _i15;
import 'package:navigation/wrappers/home_screen_wrapper.dart' as _i16;
import 'package:navigation/wrappers/interactions_screen_wrapper.dart' as _i17;
import 'package:navigation/wrappers/leisure_activity_screen_wrapper.dart'
    as _i19;
import 'package:navigation/wrappers/leisure_screen_wrapper.dart' as _i20;
import 'package:navigation/wrappers/money_screen_wrapper.dart' as _i21;
import 'package:navigation/wrappers/money_transaction_screen_wrapper.dart'
    as _i22;
import 'package:navigation/wrappers/money_upcoming_screen_wrapper.dart' as _i23;
import 'package:navigation/wrappers/payment_result_screen_wrapper.dart' as _i24;
import 'package:navigation/wrappers/report_screen_wrapper.dart' as _i25;
import 'package:navigation/wrappers/splash_screen_wrapper.dart' as _i29;
import 'package:navigation/wrappers/subscription_status_screen_wrapper.dart'
    as _i31;
import 'package:navigation/wrappers/upgrade_plan_screen_wrapper.dart' as _i33;
import 'package:navigation/wrappers/work_study_screen_wrapper.dart' as _i35;
import 'package:subscription/subscription.dart' as _i32;

/// generated route for
/// [_i1.AccountOptionsScreenWrapper]
class AccountOptionsScreenRoute
    extends _i36.PageRouteInfo<AccountOptionsScreenRouteArgs> {
  AccountOptionsScreenRoute({
    _i37.Key? key,
    _i2.AccountOptionsDiModule module = const _i2.AccountOptionsDiModule(),
    List<_i36.PageRouteInfo>? children,
  }) : super(
          AccountOptionsScreenRoute.name,
          args: AccountOptionsScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'AccountOptionsScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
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
    this.module = const _i2.AccountOptionsDiModule(),
  });

  final _i37.Key? key;

  final _i2.AccountOptionsDiModule module;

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
    extends _i36.PageRouteInfo<ActivitiesScreenRouteArgs> {
  ActivitiesScreenRoute({
    required int categoryId,
    required String categoryName,
    _i4.ActivitiesDiModule module = const _i4.ActivitiesDiModule(),
    _i37.Key? key,
    List<_i36.PageRouteInfo>? children,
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

  static _i36.PageInfo page = _i36.PageInfo(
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

  final _i37.Key? key;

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
class AddEventScreenRoute extends _i36.PageRouteInfo<AddEventScreenRouteArgs> {
  AddEventScreenRoute({
    required int categoryId,
    _i4.EventsDiModule module = const _i4.EventsDiModule(),
    _i37.Key? key,
    List<_i36.PageRouteInfo>? children,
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

  static _i36.PageInfo page = _i36.PageInfo(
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

  final _i37.Key? key;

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
class CalendarScreenRoute extends _i36.PageRouteInfo<void> {
  const CalendarScreenRoute({List<_i36.PageRouteInfo>? children})
      : super(CalendarScreenRoute.name, initialChildren: children);

  static const String name = 'CalendarScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      return const _i6.CalendarScreenWrapper();
    },
  );
}

/// generated route for
/// [_i7.CreateHealthRecordScreenWrapper]
class CreateHealthRecordScreenRoute
    extends _i36.PageRouteInfo<CreateHealthRecordScreenRouteArgs> {
  CreateHealthRecordScreenRoute({
    _i37.Key? key,
    _i8.HealthRecordDiModule module = const _i8.HealthRecordDiModule(),
    required int activityId,
    List<_i36.PageRouteInfo>? children,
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

  static _i36.PageInfo page = _i36.PageInfo(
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

  final _i37.Key? key;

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
/// [_i9.EmailSentScreenWrapper]
class EmailSentScreenRoute extends _i36.PageRouteInfo<void> {
  const EmailSentScreenRoute({List<_i36.PageRouteInfo>? children})
      : super(EmailSentScreenRoute.name, initialChildren: children);

  static const String name = 'EmailSentScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      return const _i9.EmailSentScreenWrapper();
    },
  );
}

/// generated route for
/// [_i10.EventsScreenWrapper]
class EventsScreenRoute extends _i36.PageRouteInfo<EventsScreenRouteArgs> {
  EventsScreenRoute({
    required int categoryId,
    required String categoryName,
    _i37.Key? key,
    _i4.EventsDiModule module = const _i4.EventsDiModule(),
    List<_i36.PageRouteInfo>? children,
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

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EventsScreenRouteArgs>();
      return _i10.EventsScreenWrapper(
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

  final _i37.Key? key;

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
/// [_i11.FamilyScreenWrapper]
class FamilyScreenRoute extends _i36.PageRouteInfo<void> {
  const FamilyScreenRoute({List<_i36.PageRouteInfo>? children})
      : super(FamilyScreenRoute.name, initialChildren: children);

  static const String name = 'FamilyScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      return const _i11.FamilyScreenWrapper();
    },
  );
}

/// generated route for
/// [_i12.ForgotPasswordScreenWrapper]
class ForgotPasswordScreenRoute
    extends _i36.PageRouteInfo<ForgotPasswordScreenRouteArgs> {
  ForgotPasswordScreenRoute({
    _i37.Key? key,
    _i13.ForgotPasswordDiModule module = const _i13.ForgotPasswordDiModule(),
    List<_i36.PageRouteInfo>? children,
  }) : super(
          ForgotPasswordScreenRoute.name,
          args: ForgotPasswordScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'ForgotPasswordScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ForgotPasswordScreenRouteArgs>(
        orElse: () => const ForgotPasswordScreenRouteArgs(),
      );
      return _i12.ForgotPasswordScreenWrapper(
        key: args.key,
        module: args.module,
      );
    },
  );
}

class ForgotPasswordScreenRouteArgs {
  const ForgotPasswordScreenRouteArgs({
    this.key,
    this.module = const _i13.ForgotPasswordDiModule(),
  });

  final _i37.Key? key;

  final _i13.ForgotPasswordDiModule module;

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
/// [_i14.HealthRecordsScreenWrapper]
class HealthRecordsScreenRoute
    extends _i36.PageRouteInfo<HealthRecordsScreenRouteArgs> {
  HealthRecordsScreenRoute({
    required int user,
    required int activityId,
    _i37.Key? key,
    _i8.HealthRecordDiModule module = const _i8.HealthRecordDiModule(),
    List<_i36.PageRouteInfo>? children,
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

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HealthRecordsScreenRouteArgs>();
      return _i14.HealthRecordsScreenWrapper(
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

  final _i37.Key? key;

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
/// [_i15.HealthScreenWrapper]
class HealthScreenRoute extends _i36.PageRouteInfo<void> {
  const HealthScreenRoute({List<_i36.PageRouteInfo>? children})
      : super(HealthScreenRoute.name, initialChildren: children);

  static const String name = 'HealthScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      return const _i15.HealthScreenWrapper();
    },
  );
}

/// generated route for
/// [_i16.HomeScreenWrapper]
class HomeScreenRoute extends _i36.PageRouteInfo<void> {
  const HomeScreenRoute({List<_i36.PageRouteInfo>? children})
      : super(HomeScreenRoute.name, initialChildren: children);

  static const String name = 'HomeScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      return const _i16.HomeScreenWrapper();
    },
  );
}

/// generated route for
/// [_i17.InteractionsScreenWrapper]
class InteractionsScreenRoute
    extends _i36.PageRouteInfo<InteractionsScreenRouteArgs> {
  InteractionsScreenRoute({
    _i37.Key? key,
    _i18.InteractionsDiModule module = const _i18.InteractionsDiModule(),
    List<_i36.PageRouteInfo>? children,
  }) : super(
          InteractionsScreenRoute.name,
          args: InteractionsScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'InteractionsScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InteractionsScreenRouteArgs>(
        orElse: () => const InteractionsScreenRouteArgs(),
      );
      return _i17.InteractionsScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class InteractionsScreenRouteArgs {
  const InteractionsScreenRouteArgs({
    this.key,
    this.module = const _i18.InteractionsDiModule(),
  });

  final _i37.Key? key;

  final _i18.InteractionsDiModule module;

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
/// [_i19.LeisureActivityScreenWrapper]
class LeisureActivityScreenRoute extends _i36.PageRouteInfo<void> {
  const LeisureActivityScreenRoute({List<_i36.PageRouteInfo>? children})
      : super(LeisureActivityScreenRoute.name, initialChildren: children);

  static const String name = 'LeisureActivityScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      return const _i19.LeisureActivityScreenWrapper();
    },
  );
}

/// generated route for
/// [_i20.LeisureScreenWrapper]
class LeisureScreenRoute extends _i36.PageRouteInfo<void> {
  const LeisureScreenRoute({List<_i36.PageRouteInfo>? children})
      : super(LeisureScreenRoute.name, initialChildren: children);

  static const String name = 'LeisureScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      return const _i20.LeisureScreenWrapper();
    },
  );
}

/// generated route for
/// [_i21.MoneyScreenWrapper]
class MoneyScreenRoute extends _i36.PageRouteInfo<void> {
  const MoneyScreenRoute({List<_i36.PageRouteInfo>? children})
      : super(MoneyScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      return const _i21.MoneyScreenWrapper();
    },
  );
}

/// generated route for
/// [_i22.MoneyTransactionScreenWrapper]
class MoneyTransactionScreenRoute extends _i36.PageRouteInfo<void> {
  const MoneyTransactionScreenRoute({List<_i36.PageRouteInfo>? children})
      : super(MoneyTransactionScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyTransactionScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      return const _i22.MoneyTransactionScreenWrapper();
    },
  );
}

/// generated route for
/// [_i23.MoneyUpcomingScreenWrapper]
class MoneyUpcomingScreenRoute extends _i36.PageRouteInfo<void> {
  const MoneyUpcomingScreenRoute({List<_i36.PageRouteInfo>? children})
      : super(MoneyUpcomingScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyUpcomingScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      return const _i23.MoneyUpcomingScreenWrapper();
    },
  );
}

/// generated route for
/// [_i24.PaymentResultScreenWrapper]
class PaymentResultScreenRoute
    extends _i36.PageRouteInfo<PaymentResultScreenRouteArgs> {
  PaymentResultScreenRoute({
    _i37.Key? key,
    required bool isSuccess,
    List<_i36.PageRouteInfo>? children,
  }) : super(
          PaymentResultScreenRoute.name,
          args: PaymentResultScreenRouteArgs(key: key, isSuccess: isSuccess),
          initialChildren: children,
        );

  static const String name = 'PaymentResultScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentResultScreenRouteArgs>();
      return _i24.PaymentResultScreenWrapper(
        key: args.key,
        isSuccess: args.isSuccess,
      );
    },
  );
}

class PaymentResultScreenRouteArgs {
  const PaymentResultScreenRouteArgs({this.key, required this.isSuccess});

  final _i37.Key? key;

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
/// [_i25.ReportScreenWrapper]
class ReportScreenRoute extends _i36.PageRouteInfo<void> {
  const ReportScreenRoute({List<_i36.PageRouteInfo>? children})
      : super(ReportScreenRoute.name, initialChildren: children);

  static const String name = 'ReportScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      return const _i25.ReportScreenWrapper();
    },
  );
}

/// generated route for
/// [_i26.ResetPasswordScreenWrapper]
class ResetPasswordScreenRoute
    extends _i36.PageRouteInfo<ResetPasswordScreenRouteArgs> {
  ResetPasswordScreenRoute({
    _i37.Key? key,
    required String email,
    required String otp,
    _i13.ForgotPasswordDiModule module = const _i13.ForgotPasswordDiModule(),
    List<_i36.PageRouteInfo>? children,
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

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResetPasswordScreenRouteArgs>();
      return _i26.ResetPasswordScreenWrapper(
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
    this.module = const _i13.ForgotPasswordDiModule(),
  });

  final _i37.Key? key;

  final String email;

  final String otp;

  final _i13.ForgotPasswordDiModule module;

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
/// [_i27.SignInScreenWrapper]
class SignInScreenRoute extends _i36.PageRouteInfo<SignInScreenRouteArgs> {
  SignInScreenRoute({
    _i37.Key? key,
    _i13.SignInDiModule module = const _i13.SignInDiModule(),
    List<_i36.PageRouteInfo>? children,
  }) : super(
          SignInScreenRoute.name,
          args: SignInScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SignInScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignInScreenRouteArgs>(
        orElse: () => const SignInScreenRouteArgs(),
      );
      return _i27.SignInScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SignInScreenRouteArgs {
  const SignInScreenRouteArgs({
    this.key,
    this.module = const _i13.SignInDiModule(),
  });

  final _i37.Key? key;

  final _i13.SignInDiModule module;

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
/// [_i28.SignUpScreenWrapper]
class SignUpScreenRoute extends _i36.PageRouteInfo<SignUpScreenRouteArgs> {
  SignUpScreenRoute({
    _i37.Key? key,
    _i13.SignUpDiModule module = const _i13.SignUpDiModule(),
    List<_i36.PageRouteInfo>? children,
  }) : super(
          SignUpScreenRoute.name,
          args: SignUpScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SignUpScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignUpScreenRouteArgs>(
        orElse: () => const SignUpScreenRouteArgs(),
      );
      return _i28.SignUpScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SignUpScreenRouteArgs {
  const SignUpScreenRouteArgs({
    this.key,
    this.module = const _i13.SignUpDiModule(),
  });

  final _i37.Key? key;

  final _i13.SignUpDiModule module;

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
/// [_i29.SplashScreenWrapper]
class SplashScreenRoute extends _i36.PageRouteInfo<SplashScreenRouteArgs> {
  SplashScreenRoute({
    _i37.Key? key,
    _i13.SplashDiModule module = const _i13.SplashDiModule(),
    List<_i36.PageRouteInfo>? children,
  }) : super(
          SplashScreenRoute.name,
          args: SplashScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SplashScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SplashScreenRouteArgs>(
        orElse: () => const SplashScreenRouteArgs(),
      );
      return _i29.SplashScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SplashScreenRouteArgs {
  const SplashScreenRouteArgs({
    this.key,
    this.module = const _i13.SplashDiModule(),
  });

  final _i37.Key? key;

  final _i13.SplashDiModule module;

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
/// [_i30.StartScreenWrapper]
class StartScreenRoute extends _i36.PageRouteInfo<void> {
  const StartScreenRoute({List<_i36.PageRouteInfo>? children})
      : super(StartScreenRoute.name, initialChildren: children);

  static const String name = 'StartScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      return const _i30.StartScreenWrapper();
    },
  );
}

/// generated route for
/// [_i31.SubscriptionStatusScreenWrapper]
class SubscriptionStatusScreenRoute
    extends _i36.PageRouteInfo<SubscriptionStatusScreenRouteArgs> {
  SubscriptionStatusScreenRoute({
    _i37.Key? key,
    _i32.SubscriptionStatusDiModule module =
        const _i32.SubscriptionStatusDiModule(),
    List<_i36.PageRouteInfo>? children,
  }) : super(
          SubscriptionStatusScreenRoute.name,
          args: SubscriptionStatusScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SubscriptionStatusScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SubscriptionStatusScreenRouteArgs>(
        orElse: () => const SubscriptionStatusScreenRouteArgs(),
      );
      return _i31.SubscriptionStatusScreenWrapper(
        key: args.key,
        module: args.module,
      );
    },
  );
}

class SubscriptionStatusScreenRouteArgs {
  const SubscriptionStatusScreenRouteArgs({
    this.key,
    this.module = const _i32.SubscriptionStatusDiModule(),
  });

  final _i37.Key? key;

  final _i32.SubscriptionStatusDiModule module;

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
/// [_i33.UpgradePlanScreenWrapper]
class UpgradePlanScreenRoute
    extends _i36.PageRouteInfo<UpgradePlanScreenRouteArgs> {
  UpgradePlanScreenRoute({
    _i37.Key? key,
    _i32.SubscriptionPlanDiModule module =
        const _i32.SubscriptionPlanDiModule(),
    List<_i36.PageRouteInfo>? children,
  }) : super(
          UpgradePlanScreenRoute.name,
          args: UpgradePlanScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'UpgradePlanScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<UpgradePlanScreenRouteArgs>(
        orElse: () => const UpgradePlanScreenRouteArgs(),
      );
      return _i33.UpgradePlanScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class UpgradePlanScreenRouteArgs {
  const UpgradePlanScreenRouteArgs({
    this.key,
    this.module = const _i32.SubscriptionPlanDiModule(),
  });

  final _i37.Key? key;

  final _i32.SubscriptionPlanDiModule module;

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
/// [_i34.VerifyOtpScreenWrapper]
class VerifyOtpScreenRoute
    extends _i36.PageRouteInfo<VerifyOtpScreenRouteArgs> {
  VerifyOtpScreenRoute({
    required String email,
    _i13.ForgotPasswordDiModule module = const _i13.ForgotPasswordDiModule(),
    _i37.Key? key,
    List<_i36.PageRouteInfo>? children,
  }) : super(
          VerifyOtpScreenRoute.name,
          args:
              VerifyOtpScreenRouteArgs(email: email, module: module, key: key),
          initialChildren: children,
        );

  static const String name = 'VerifyOtpScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VerifyOtpScreenRouteArgs>();
      return _i34.VerifyOtpScreenWrapper(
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
    this.module = const _i13.ForgotPasswordDiModule(),
    this.key,
  });

  final String email;

  final _i13.ForgotPasswordDiModule module;

  final _i37.Key? key;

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
/// [_i35.WorkStudyScreenWrapper]
class WorkStudyScreenRoute
    extends _i36.PageRouteInfo<WorkStudyScreenRouteArgs> {
  WorkStudyScreenRoute({
    _i37.Key? key,
    _i4.ActivitiesDiModule module = const _i4.ActivitiesDiModule(),
    List<_i36.PageRouteInfo>? children,
  }) : super(
          WorkStudyScreenRoute.name,
          args: WorkStudyScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'WorkStudyScreenRoute';

  static _i36.PageInfo page = _i36.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WorkStudyScreenRouteArgs>(
        orElse: () => const WorkStudyScreenRouteArgs(),
      );
      return _i35.WorkStudyScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class WorkStudyScreenRouteArgs {
  const WorkStudyScreenRouteArgs({
    this.key,
    this.module = const _i4.ActivitiesDiModule(),
  });

  final _i37.Key? key;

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
