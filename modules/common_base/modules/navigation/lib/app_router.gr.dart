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
import 'package:auth/auth.dart' as _i11;
import 'package:auto_route/auto_route.dart' as _i31;
import 'package:flutter/material.dart' as _i32;
import 'package:navigation/wrappers/account_options_screen_wrapper.dart' as _i1;
import 'package:navigation/wrappers/activities_screen_wrapper.dart' as _i3;
import 'package:navigation/wrappers/add_event_screen_wrapper.dart' as _i5;
import 'package:navigation/wrappers/auth_wrappers/email_sent_screen_wrapper.dart'
    as _i7;
import 'package:navigation/wrappers/auth_wrappers/forgot_password_screen_wrapper.dart'
    as _i10;
import 'package:navigation/wrappers/auth_wrappers/reset_password_screen_wrapper.dart'
    as _i21;
import 'package:navigation/wrappers/auth_wrappers/sign_in_screen_wrapper.dart'
    as _i22;
import 'package:navigation/wrappers/auth_wrappers/sign_up_screen_wrapper.dart'
    as _i23;
import 'package:navigation/wrappers/auth_wrappers/start_screen_wrapper.dart'
    as _i25;
import 'package:navigation/wrappers/auth_wrappers/verify_otp_screen_wrapper.dart'
    as _i29;
import 'package:navigation/wrappers/calendar_screen_wrapper.dart' as _i6;
import 'package:navigation/wrappers/events_screen_wrapper.dart' as _i8;
import 'package:navigation/wrappers/family_screen_wrapper.dart' as _i9;
import 'package:navigation/wrappers/health_screen_wrapper.dart' as _i12;
import 'package:navigation/wrappers/home_screen_wrapper.dart' as _i13;
import 'package:navigation/wrappers/interactions_screen_wrapper.dart' as _i14;
import 'package:navigation/wrappers/leisure_activity_screen_wrapper.dart'
    as _i15;
import 'package:navigation/wrappers/leisure_screen_wrapper.dart' as _i16;
import 'package:navigation/wrappers/money_screen_wrapper.dart' as _i17;
import 'package:navigation/wrappers/money_transaction_screen_wrapper.dart'
    as _i18;
import 'package:navigation/wrappers/money_upcoming_screen_wrapper.dart' as _i19;
import 'package:navigation/wrappers/payment_result_screen_wrapper.dart' as _i20;
import 'package:navigation/wrappers/splash_screen_wrapper.dart' as _i24;
import 'package:navigation/wrappers/subscription_status_screen_wrapper.dart'
    as _i26;
import 'package:navigation/wrappers/upgrade_plan_screen_wrapper.dart' as _i28;
import 'package:navigation/wrappers/work_study_screen_wrapper.dart' as _i30;
import 'package:subscription/subscription.dart' as _i27;

/// generated route for
/// [_i1.AccountOptionsScreenWrapper]
class AccountOptionsScreenRoute
    extends _i31.PageRouteInfo<AccountOptionsScreenRouteArgs> {
  AccountOptionsScreenRoute({
    _i32.Key? key,
    _i2.AccountOptionsDiModule module = const _i2.AccountOptionsDiModule(),
    List<_i31.PageRouteInfo>? children,
  }) : super(
          AccountOptionsScreenRoute.name,
          args: AccountOptionsScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'AccountOptionsScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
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

  final _i32.Key? key;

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
    extends _i31.PageRouteInfo<ActivitiesScreenRouteArgs> {
  ActivitiesScreenRoute({
    required int categoryId,
    required String categoryName,
    _i4.ActivitiesDiModule module = const _i4.ActivitiesDiModule(),
    _i32.Key? key,
    List<_i31.PageRouteInfo>? children,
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

  static _i31.PageInfo page = _i31.PageInfo(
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

  final _i32.Key? key;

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
class AddEventScreenRoute extends _i31.PageRouteInfo<AddEventScreenRouteArgs> {
  AddEventScreenRoute({
    required int categoryId,
    _i4.EventsDiModule module = const _i4.EventsDiModule(),
    _i32.Key? key,
    List<_i31.PageRouteInfo>? children,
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

  static _i31.PageInfo page = _i31.PageInfo(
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

  final _i32.Key? key;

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
class CalendarScreenRoute extends _i31.PageRouteInfo<void> {
  const CalendarScreenRoute({List<_i31.PageRouteInfo>? children})
      : super(CalendarScreenRoute.name, initialChildren: children);

  static const String name = 'CalendarScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i6.CalendarScreenWrapper();
    },
  );
}

/// generated route for
/// [_i7.EmailSentScreenWrapper]
class EmailSentScreenRoute extends _i31.PageRouteInfo<void> {
  const EmailSentScreenRoute({List<_i31.PageRouteInfo>? children})
      : super(EmailSentScreenRoute.name, initialChildren: children);

  static const String name = 'EmailSentScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i7.EmailSentScreenWrapper();
    },
  );
}

/// generated route for
/// [_i8.EventsScreenWrapper]
class EventsScreenRoute extends _i31.PageRouteInfo<EventsScreenRouteArgs> {
  EventsScreenRoute({
    required int categoryId,
    required String categoryName,
    _i32.Key? key,
    _i4.EventsDiModule module = const _i4.EventsDiModule(),
    List<_i31.PageRouteInfo>? children,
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

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EventsScreenRouteArgs>();
      return _i8.EventsScreenWrapper(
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

  final _i32.Key? key;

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
/// [_i9.FamilyScreenWrapper]
class FamilyScreenRoute extends _i31.PageRouteInfo<void> {
  const FamilyScreenRoute({List<_i31.PageRouteInfo>? children})
      : super(FamilyScreenRoute.name, initialChildren: children);

  static const String name = 'FamilyScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i9.FamilyScreenWrapper();
    },
  );
}

/// generated route for
/// [_i10.ForgotPasswordScreenWrapper]
class ForgotPasswordScreenRoute
    extends _i31.PageRouteInfo<ForgotPasswordScreenRouteArgs> {
  ForgotPasswordScreenRoute({
    _i32.Key? key,
    _i11.ForgotPasswordDiModule module = const _i11.ForgotPasswordDiModule(),
    List<_i31.PageRouteInfo>? children,
  }) : super(
          ForgotPasswordScreenRoute.name,
          args: ForgotPasswordScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'ForgotPasswordScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ForgotPasswordScreenRouteArgs>(
        orElse: () => const ForgotPasswordScreenRouteArgs(),
      );
      return _i10.ForgotPasswordScreenWrapper(
        key: args.key,
        module: args.module,
      );
    },
  );
}

class ForgotPasswordScreenRouteArgs {
  const ForgotPasswordScreenRouteArgs({
    this.key,
    this.module = const _i11.ForgotPasswordDiModule(),
  });

  final _i32.Key? key;

  final _i11.ForgotPasswordDiModule module;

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
/// [_i12.HealthScreenWrapper]
class HealthScreenRoute extends _i31.PageRouteInfo<void> {
  const HealthScreenRoute({List<_i31.PageRouteInfo>? children})
      : super(HealthScreenRoute.name, initialChildren: children);

  static const String name = 'HealthScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i12.HealthScreenWrapper();
    },
  );
}

/// generated route for
/// [_i13.HomeScreenWrapper]
class HomeScreenRoute extends _i31.PageRouteInfo<void> {
  const HomeScreenRoute({List<_i31.PageRouteInfo>? children})
      : super(HomeScreenRoute.name, initialChildren: children);

  static const String name = 'HomeScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i13.HomeScreenWrapper();
    },
  );
}

/// generated route for
/// [_i14.InteractionsScreenWrapper]
class InteractionsScreenRoute extends _i31.PageRouteInfo<void> {
  const InteractionsScreenRoute({List<_i31.PageRouteInfo>? children})
      : super(InteractionsScreenRoute.name, initialChildren: children);

  static const String name = 'InteractionsScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i14.InteractionsScreenWrapper();
    },
  );
}

/// generated route for
/// [_i15.LeisureActivityScreenWrapper]
class LeisureActivityScreenRoute extends _i31.PageRouteInfo<void> {
  const LeisureActivityScreenRoute({List<_i31.PageRouteInfo>? children})
      : super(LeisureActivityScreenRoute.name, initialChildren: children);

  static const String name = 'LeisureActivityScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i15.LeisureActivityScreenWrapper();
    },
  );
}

/// generated route for
/// [_i16.LeisureScreenWrapper]
class LeisureScreenRoute extends _i31.PageRouteInfo<void> {
  const LeisureScreenRoute({List<_i31.PageRouteInfo>? children})
      : super(LeisureScreenRoute.name, initialChildren: children);

  static const String name = 'LeisureScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i16.LeisureScreenWrapper();
    },
  );
}

/// generated route for
/// [_i17.MoneyScreenWrapper]
class MoneyScreenRoute extends _i31.PageRouteInfo<void> {
  const MoneyScreenRoute({List<_i31.PageRouteInfo>? children})
      : super(MoneyScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i17.MoneyScreenWrapper();
    },
  );
}

/// generated route for
/// [_i18.MoneyTransactionScreenWrapper]
class MoneyTransactionScreenRoute extends _i31.PageRouteInfo<void> {
  const MoneyTransactionScreenRoute({List<_i31.PageRouteInfo>? children})
      : super(MoneyTransactionScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyTransactionScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i18.MoneyTransactionScreenWrapper();
    },
  );
}

/// generated route for
/// [_i19.MoneyUpcomingScreenWrapper]
class MoneyUpcomingScreenRoute extends _i31.PageRouteInfo<void> {
  const MoneyUpcomingScreenRoute({List<_i31.PageRouteInfo>? children})
      : super(MoneyUpcomingScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyUpcomingScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i19.MoneyUpcomingScreenWrapper();
    },
  );
}

/// generated route for
/// [_i20.PaymentResultScreenWrapper]
class PaymentResultScreenRoute
    extends _i31.PageRouteInfo<PaymentResultScreenRouteArgs> {
  PaymentResultScreenRoute({
    _i32.Key? key,
    required bool isSuccess,
    List<_i31.PageRouteInfo>? children,
  }) : super(
          PaymentResultScreenRoute.name,
          args: PaymentResultScreenRouteArgs(key: key, isSuccess: isSuccess),
          initialChildren: children,
        );

  static const String name = 'PaymentResultScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentResultScreenRouteArgs>();
      return _i20.PaymentResultScreenWrapper(
        key: args.key,
        isSuccess: args.isSuccess,
      );
    },
  );
}

class PaymentResultScreenRouteArgs {
  const PaymentResultScreenRouteArgs({this.key, required this.isSuccess});

  final _i32.Key? key;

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
/// [_i21.ResetPasswordScreenWrapper]
class ResetPasswordScreenRoute
    extends _i31.PageRouteInfo<ResetPasswordScreenRouteArgs> {
  ResetPasswordScreenRoute({
    _i32.Key? key,
    required String email,
    required String otp,
    _i11.ForgotPasswordDiModule module = const _i11.ForgotPasswordDiModule(),
    List<_i31.PageRouteInfo>? children,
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

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResetPasswordScreenRouteArgs>();
      return _i21.ResetPasswordScreenWrapper(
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
    this.module = const _i11.ForgotPasswordDiModule(),
  });

  final _i32.Key? key;

  final String email;

  final String otp;

  final _i11.ForgotPasswordDiModule module;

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
/// [_i22.SignInScreenWrapper]
class SignInScreenRoute extends _i31.PageRouteInfo<SignInScreenRouteArgs> {
  SignInScreenRoute({
    _i32.Key? key,
    _i11.SignInDiModule module = const _i11.SignInDiModule(),
    List<_i31.PageRouteInfo>? children,
  }) : super(
          SignInScreenRoute.name,
          args: SignInScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SignInScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignInScreenRouteArgs>(
        orElse: () => const SignInScreenRouteArgs(),
      );
      return _i22.SignInScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SignInScreenRouteArgs {
  const SignInScreenRouteArgs({
    this.key,
    this.module = const _i11.SignInDiModule(),
  });

  final _i32.Key? key;

  final _i11.SignInDiModule module;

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
/// [_i23.SignUpScreenWrapper]
class SignUpScreenRoute extends _i31.PageRouteInfo<SignUpScreenRouteArgs> {
  SignUpScreenRoute({
    _i32.Key? key,
    _i11.SignUpDiModule module = const _i11.SignUpDiModule(),
    List<_i31.PageRouteInfo>? children,
  }) : super(
          SignUpScreenRoute.name,
          args: SignUpScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SignUpScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignUpScreenRouteArgs>(
        orElse: () => const SignUpScreenRouteArgs(),
      );
      return _i23.SignUpScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SignUpScreenRouteArgs {
  const SignUpScreenRouteArgs({
    this.key,
    this.module = const _i11.SignUpDiModule(),
  });

  final _i32.Key? key;

  final _i11.SignUpDiModule module;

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
/// [_i24.SplashScreenWrapper]
class SplashScreenRoute extends _i31.PageRouteInfo<SplashScreenRouteArgs> {
  SplashScreenRoute({
    _i32.Key? key,
    _i11.SplashDiModule module = const _i11.SplashDiModule(),
    List<_i31.PageRouteInfo>? children,
  }) : super(
          SplashScreenRoute.name,
          args: SplashScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SplashScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SplashScreenRouteArgs>(
        orElse: () => const SplashScreenRouteArgs(),
      );
      return _i24.SplashScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SplashScreenRouteArgs {
  const SplashScreenRouteArgs({
    this.key,
    this.module = const _i11.SplashDiModule(),
  });

  final _i32.Key? key;

  final _i11.SplashDiModule module;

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
/// [_i25.StartScreenWrapper]
class StartScreenRoute extends _i31.PageRouteInfo<void> {
  const StartScreenRoute({List<_i31.PageRouteInfo>? children})
      : super(StartScreenRoute.name, initialChildren: children);

  static const String name = 'StartScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i25.StartScreenWrapper();
    },
  );
}

/// generated route for
/// [_i26.SubscriptionStatusScreenWrapper]
class SubscriptionStatusScreenRoute
    extends _i31.PageRouteInfo<SubscriptionStatusScreenRouteArgs> {
  SubscriptionStatusScreenRoute({
    _i32.Key? key,
    required bool isPro,
    _i27.SubscriptionStatusDiModule module =
        const _i27.SubscriptionStatusDiModule(),
    List<_i31.PageRouteInfo>? children,
  }) : super(
          SubscriptionStatusScreenRoute.name,
          args: SubscriptionStatusScreenRouteArgs(
            key: key,
            isPro: isPro,
            module: module,
          ),
          initialChildren: children,
        );

  static const String name = 'SubscriptionStatusScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SubscriptionStatusScreenRouteArgs>();
      return _i26.SubscriptionStatusScreenWrapper(
        key: args.key,
        isPro: args.isPro,
        module: args.module,
      );
    },
  );
}

class SubscriptionStatusScreenRouteArgs {
  const SubscriptionStatusScreenRouteArgs({
    this.key,
    required this.isPro,
    this.module = const _i27.SubscriptionStatusDiModule(),
  });

  final _i32.Key? key;

  final bool isPro;

  final _i27.SubscriptionStatusDiModule module;

  @override
  String toString() {
    return 'SubscriptionStatusScreenRouteArgs{key: $key, isPro: $isPro, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SubscriptionStatusScreenRouteArgs) return false;
    return key == other.key && isPro == other.isPro && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ isPro.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i28.UpgradePlanScreenWrapper]
class UpgradePlanScreenRoute
    extends _i31.PageRouteInfo<UpgradePlanScreenRouteArgs> {
  UpgradePlanScreenRoute({
    _i32.Key? key,
    _i27.SubscriptionPlanDiModule module =
        const _i27.SubscriptionPlanDiModule(),
    List<_i31.PageRouteInfo>? children,
  }) : super(
          UpgradePlanScreenRoute.name,
          args: UpgradePlanScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'UpgradePlanScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<UpgradePlanScreenRouteArgs>(
        orElse: () => const UpgradePlanScreenRouteArgs(),
      );
      return _i28.UpgradePlanScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class UpgradePlanScreenRouteArgs {
  const UpgradePlanScreenRouteArgs({
    this.key,
    this.module = const _i27.SubscriptionPlanDiModule(),
  });

  final _i32.Key? key;

  final _i27.SubscriptionPlanDiModule module;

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
/// [_i29.VerifyOtpScreenWrapper]
class VerifyOtpScreenRoute
    extends _i31.PageRouteInfo<VerifyOtpScreenRouteArgs> {
  VerifyOtpScreenRoute({
    required String email,
    _i11.ForgotPasswordDiModule module = const _i11.ForgotPasswordDiModule(),
    _i32.Key? key,
    List<_i31.PageRouteInfo>? children,
  }) : super(
          VerifyOtpScreenRoute.name,
          args:
              VerifyOtpScreenRouteArgs(email: email, module: module, key: key),
          initialChildren: children,
        );

  static const String name = 'VerifyOtpScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VerifyOtpScreenRouteArgs>();
      return _i29.VerifyOtpScreenWrapper(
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
    this.module = const _i11.ForgotPasswordDiModule(),
    this.key,
  });

  final String email;

  final _i11.ForgotPasswordDiModule module;

  final _i32.Key? key;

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
/// [_i30.WorkStudyScreenWrapper]
class WorkStudyScreenRoute
    extends _i31.PageRouteInfo<WorkStudyScreenRouteArgs> {
  WorkStudyScreenRoute({
    _i32.Key? key,
    _i4.ActivitiesDiModule module = const _i4.ActivitiesDiModule(),
    List<_i31.PageRouteInfo>? children,
  }) : super(
          WorkStudyScreenRoute.name,
          args: WorkStudyScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'WorkStudyScreenRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WorkStudyScreenRouteArgs>(
        orElse: () => const WorkStudyScreenRouteArgs(),
      );
      return _i30.WorkStudyScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class WorkStudyScreenRouteArgs {
  const WorkStudyScreenRouteArgs({
    this.key,
    this.module = const _i4.ActivitiesDiModule(),
  });

  final _i32.Key? key;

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
