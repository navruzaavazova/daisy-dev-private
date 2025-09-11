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
import 'package:auth/auth.dart' as _i10;
import 'package:auto_route/auto_route.dart' as _i29;
import 'package:flutter/material.dart' as _i30;
import 'package:navigation/wrappers/account_options_screen_wrapper.dart' as _i1;
import 'package:navigation/wrappers/activities_screen_wrapper.dart' as _i3;
import 'package:navigation/wrappers/add_event_screen_wrapper.dart' as _i5;
import 'package:navigation/wrappers/auth_wrappers/email_sent_screen_wrapper.dart'
    as _i6;
import 'package:navigation/wrappers/auth_wrappers/forgot_password_screen_wrapper.dart'
    as _i9;
import 'package:navigation/wrappers/auth_wrappers/reset_password_screen_wrapper.dart'
    as _i19;
import 'package:navigation/wrappers/auth_wrappers/sign_in_screen_wrapper.dart'
    as _i20;
import 'package:navigation/wrappers/auth_wrappers/sign_up_screen_wrapper.dart'
    as _i21;
import 'package:navigation/wrappers/auth_wrappers/start_screen_wrapper.dart'
    as _i23;
import 'package:navigation/wrappers/auth_wrappers/verify_otp_screen_wrapper.dart'
    as _i27;
import 'package:navigation/wrappers/events_screen_wrapper.dart' as _i7;
import 'package:navigation/wrappers/family_screen_wrapper.dart' as _i8;
import 'package:navigation/wrappers/health_screen_wrapper.dart' as _i11;
import 'package:navigation/wrappers/home_screen_wrapper.dart' as _i12;
import 'package:navigation/wrappers/leisure_activity_screen_wrapper.dart'
    as _i13;
import 'package:navigation/wrappers/leisure_screen_wrapper.dart' as _i14;
import 'package:navigation/wrappers/money_screen_wrapper.dart' as _i15;
import 'package:navigation/wrappers/money_transaction_screen_wrapper.dart'
    as _i16;
import 'package:navigation/wrappers/money_upcoming_screen_wrapper.dart' as _i17;
import 'package:navigation/wrappers/payment_result_screen_wrapper.dart' as _i18;
import 'package:navigation/wrappers/splash_screen_wrapper.dart' as _i22;
import 'package:navigation/wrappers/subscription_status_screen_wrapper.dart'
    as _i24;
import 'package:navigation/wrappers/upgrade_plan_screen_wrapper.dart' as _i26;
import 'package:navigation/wrappers/work_study_screen_wrapper.dart' as _i28;
import 'package:subscription/subscription.dart' as _i25;

/// generated route for
/// [_i1.AccountOptionsScreenWrapper]
class AccountOptionsScreenRoute
    extends _i29.PageRouteInfo<AccountOptionsScreenRouteArgs> {
  AccountOptionsScreenRoute({
    _i30.Key? key,
    _i2.AccountOptionsDiModule module = const _i2.AccountOptionsDiModule(),
    List<_i29.PageRouteInfo>? children,
  }) : super(
          AccountOptionsScreenRoute.name,
          args: AccountOptionsScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'AccountOptionsScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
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

  final _i30.Key? key;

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
    extends _i29.PageRouteInfo<ActivitiesScreenRouteArgs> {
  ActivitiesScreenRoute({
    _i30.Key? key,
    _i4.ActivitiesDiModule module = const _i4.ActivitiesDiModule(),
    List<_i29.PageRouteInfo>? children,
  }) : super(
          ActivitiesScreenRoute.name,
          args: ActivitiesScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'ActivitiesScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ActivitiesScreenRouteArgs>(
        orElse: () => const ActivitiesScreenRouteArgs(),
      );
      return _i3.ActivitiesScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class ActivitiesScreenRouteArgs {
  const ActivitiesScreenRouteArgs({
    this.key,
    this.module = const _i4.ActivitiesDiModule(),
  });

  final _i30.Key? key;

  final _i4.ActivitiesDiModule module;

  @override
  String toString() {
    return 'ActivitiesScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ActivitiesScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i5.AddEventScreenWrapper]
class AddEventScreenRoute extends _i29.PageRouteInfo<AddEventScreenRouteArgs> {
  AddEventScreenRoute({
    required bool isEdit,
    _i4.EventsDiModule module = const _i4.EventsDiModule(),
    int? eventId,
    _i30.Key? key,
    List<_i29.PageRouteInfo>? children,
  }) : super(
          AddEventScreenRoute.name,
          args: AddEventScreenRouteArgs(
            isEdit: isEdit,
            module: module,
            eventId: eventId,
            key: key,
          ),
          initialChildren: children,
        );

  static const String name = 'AddEventScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddEventScreenRouteArgs>();
      return _i5.AddEventScreenWrapper(
        isEdit: args.isEdit,
        module: args.module,
        eventId: args.eventId,
        key: args.key,
      );
    },
  );
}

class AddEventScreenRouteArgs {
  const AddEventScreenRouteArgs({
    required this.isEdit,
    this.module = const _i4.EventsDiModule(),
    this.eventId,
    this.key,
  });

  final bool isEdit;

  final _i4.EventsDiModule module;

  final int? eventId;

  final _i30.Key? key;

  @override
  String toString() {
    return 'AddEventScreenRouteArgs{isEdit: $isEdit, module: $module, eventId: $eventId, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AddEventScreenRouteArgs) return false;
    return isEdit == other.isEdit &&
        module == other.module &&
        eventId == other.eventId &&
        key == other.key;
  }

  @override
  int get hashCode =>
      isEdit.hashCode ^ module.hashCode ^ eventId.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i6.EmailSentScreenWrapper]
class EmailSentScreenRoute extends _i29.PageRouteInfo<void> {
  const EmailSentScreenRoute({List<_i29.PageRouteInfo>? children})
      : super(EmailSentScreenRoute.name, initialChildren: children);

  static const String name = 'EmailSentScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i6.EmailSentScreenWrapper();
    },
  );
}

/// generated route for
/// [_i7.EventsScreenWrapper]
class EventsScreenRoute extends _i29.PageRouteInfo<EventsScreenRouteArgs> {
  EventsScreenRoute({
    _i30.Key? key,
    _i4.EventsDiModule module = const _i4.EventsDiModule(),
    List<_i29.PageRouteInfo>? children,
  }) : super(
          EventsScreenRoute.name,
          args: EventsScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'EventsScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EventsScreenRouteArgs>(
        orElse: () => const EventsScreenRouteArgs(),
      );
      return _i7.EventsScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class EventsScreenRouteArgs {
  const EventsScreenRouteArgs({
    this.key,
    this.module = const _i4.EventsDiModule(),
  });

  final _i30.Key? key;

  final _i4.EventsDiModule module;

  @override
  String toString() {
    return 'EventsScreenRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EventsScreenRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i8.FamilyScreenWrapper]
class FamilyScreenRoute extends _i29.PageRouteInfo<void> {
  const FamilyScreenRoute({List<_i29.PageRouteInfo>? children})
      : super(FamilyScreenRoute.name, initialChildren: children);

  static const String name = 'FamilyScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i8.FamilyScreenWrapper();
    },
  );
}

/// generated route for
/// [_i9.ForgotPasswordScreenWrapper]
class ForgotPasswordScreenRoute
    extends _i29.PageRouteInfo<ForgotPasswordScreenRouteArgs> {
  ForgotPasswordScreenRoute({
    _i30.Key? key,
    _i10.ForgotPasswordDiModule module = const _i10.ForgotPasswordDiModule(),
    List<_i29.PageRouteInfo>? children,
  }) : super(
          ForgotPasswordScreenRoute.name,
          args: ForgotPasswordScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'ForgotPasswordScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ForgotPasswordScreenRouteArgs>(
        orElse: () => const ForgotPasswordScreenRouteArgs(),
      );
      return _i9.ForgotPasswordScreenWrapper(
        key: args.key,
        module: args.module,
      );
    },
  );
}

class ForgotPasswordScreenRouteArgs {
  const ForgotPasswordScreenRouteArgs({
    this.key,
    this.module = const _i10.ForgotPasswordDiModule(),
  });

  final _i30.Key? key;

  final _i10.ForgotPasswordDiModule module;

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
/// [_i11.HealthScreenWrapper]
class HealthScreenRoute extends _i29.PageRouteInfo<void> {
  const HealthScreenRoute({List<_i29.PageRouteInfo>? children})
      : super(HealthScreenRoute.name, initialChildren: children);

  static const String name = 'HealthScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i11.HealthScreenWrapper();
    },
  );
}

/// generated route for
/// [_i12.HomeScreenWrapper]
class HomeScreenRoute extends _i29.PageRouteInfo<void> {
  const HomeScreenRoute({List<_i29.PageRouteInfo>? children})
      : super(HomeScreenRoute.name, initialChildren: children);

  static const String name = 'HomeScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i12.HomeScreenWrapper();
    },
  );
}

/// generated route for
/// [_i13.LeisureActivityScreenWrapper]
class LeisureActivityScreenRoute extends _i29.PageRouteInfo<void> {
  const LeisureActivityScreenRoute({List<_i29.PageRouteInfo>? children})
      : super(LeisureActivityScreenRoute.name, initialChildren: children);

  static const String name = 'LeisureActivityScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i13.LeisureActivityScreenWrapper();
    },
  );
}

/// generated route for
/// [_i14.LeisureScreenWrapper]
class LeisureScreenRoute extends _i29.PageRouteInfo<void> {
  const LeisureScreenRoute({List<_i29.PageRouteInfo>? children})
      : super(LeisureScreenRoute.name, initialChildren: children);

  static const String name = 'LeisureScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i14.LeisureScreenWrapper();
    },
  );
}

/// generated route for
/// [_i15.MoneyScreenWrapper]
class MoneyScreenRoute extends _i29.PageRouteInfo<void> {
  const MoneyScreenRoute({List<_i29.PageRouteInfo>? children})
      : super(MoneyScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i15.MoneyScreenWrapper();
    },
  );
}

/// generated route for
/// [_i16.MoneyTransactionScreenWrapper]
class MoneyTransactionScreenRoute extends _i29.PageRouteInfo<void> {
  const MoneyTransactionScreenRoute({List<_i29.PageRouteInfo>? children})
      : super(MoneyTransactionScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyTransactionScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i16.MoneyTransactionScreenWrapper();
    },
  );
}

/// generated route for
/// [_i17.MoneyUpcomingScreenWrapper]
class MoneyUpcomingScreenRoute extends _i29.PageRouteInfo<void> {
  const MoneyUpcomingScreenRoute({List<_i29.PageRouteInfo>? children})
      : super(MoneyUpcomingScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyUpcomingScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i17.MoneyUpcomingScreenWrapper();
    },
  );
}

/// generated route for
/// [_i18.PaymentResultScreenWrapper]
class PaymentResultScreenRoute
    extends _i29.PageRouteInfo<PaymentResultScreenRouteArgs> {
  PaymentResultScreenRoute({
    _i30.Key? key,
    required bool isSuccess,
    List<_i29.PageRouteInfo>? children,
  }) : super(
          PaymentResultScreenRoute.name,
          args: PaymentResultScreenRouteArgs(key: key, isSuccess: isSuccess),
          initialChildren: children,
        );

  static const String name = 'PaymentResultScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentResultScreenRouteArgs>();
      return _i18.PaymentResultScreenWrapper(
        key: args.key,
        isSuccess: args.isSuccess,
      );
    },
  );
}

class PaymentResultScreenRouteArgs {
  const PaymentResultScreenRouteArgs({this.key, required this.isSuccess});

  final _i30.Key? key;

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
/// [_i19.ResetPasswordScreenWrapper]
class ResetPasswordScreenRoute
    extends _i29.PageRouteInfo<ResetPasswordScreenRouteArgs> {
  ResetPasswordScreenRoute({
    _i30.Key? key,
    required String email,
    required String otp,
    _i10.ForgotPasswordDiModule module = const _i10.ForgotPasswordDiModule(),
    List<_i29.PageRouteInfo>? children,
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

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResetPasswordScreenRouteArgs>();
      return _i19.ResetPasswordScreenWrapper(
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
    this.module = const _i10.ForgotPasswordDiModule(),
  });

  final _i30.Key? key;

  final String email;

  final String otp;

  final _i10.ForgotPasswordDiModule module;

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
/// [_i20.SignInScreenWrapper]
class SignInScreenRoute extends _i29.PageRouteInfo<SignInScreenRouteArgs> {
  SignInScreenRoute({
    _i30.Key? key,
    _i10.SignInDiModule module = const _i10.SignInDiModule(),
    List<_i29.PageRouteInfo>? children,
  }) : super(
          SignInScreenRoute.name,
          args: SignInScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SignInScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignInScreenRouteArgs>(
        orElse: () => const SignInScreenRouteArgs(),
      );
      return _i20.SignInScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SignInScreenRouteArgs {
  const SignInScreenRouteArgs({
    this.key,
    this.module = const _i10.SignInDiModule(),
  });

  final _i30.Key? key;

  final _i10.SignInDiModule module;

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
/// [_i21.SignUpScreenWrapper]
class SignUpScreenRoute extends _i29.PageRouteInfo<SignUpScreenRouteArgs> {
  SignUpScreenRoute({
    _i30.Key? key,
    _i10.SignUpDiModule module = const _i10.SignUpDiModule(),
    List<_i29.PageRouteInfo>? children,
  }) : super(
          SignUpScreenRoute.name,
          args: SignUpScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SignUpScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignUpScreenRouteArgs>(
        orElse: () => const SignUpScreenRouteArgs(),
      );
      return _i21.SignUpScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SignUpScreenRouteArgs {
  const SignUpScreenRouteArgs({
    this.key,
    this.module = const _i10.SignUpDiModule(),
  });

  final _i30.Key? key;

  final _i10.SignUpDiModule module;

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
/// [_i22.SplashScreenWrapper]
class SplashScreenRoute extends _i29.PageRouteInfo<SplashScreenRouteArgs> {
  SplashScreenRoute({
    _i30.Key? key,
    _i10.SplashDiModule module = const _i10.SplashDiModule(),
    List<_i29.PageRouteInfo>? children,
  }) : super(
          SplashScreenRoute.name,
          args: SplashScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SplashScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SplashScreenRouteArgs>(
        orElse: () => const SplashScreenRouteArgs(),
      );
      return _i22.SplashScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SplashScreenRouteArgs {
  const SplashScreenRouteArgs({
    this.key,
    this.module = const _i10.SplashDiModule(),
  });

  final _i30.Key? key;

  final _i10.SplashDiModule module;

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
/// [_i23.StartScreenWrapper]
class StartScreenRoute extends _i29.PageRouteInfo<void> {
  const StartScreenRoute({List<_i29.PageRouteInfo>? children})
      : super(StartScreenRoute.name, initialChildren: children);

  static const String name = 'StartScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i23.StartScreenWrapper();
    },
  );
}

/// generated route for
/// [_i24.SubscriptionStatusScreenWrapper]
class SubscriptionStatusScreenRoute
    extends _i29.PageRouteInfo<SubscriptionStatusScreenRouteArgs> {
  SubscriptionStatusScreenRoute({
    _i30.Key? key,
    required bool isPro,
    _i25.SubscriptionStatusDiModule module =
        const _i25.SubscriptionStatusDiModule(),
    List<_i29.PageRouteInfo>? children,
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

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SubscriptionStatusScreenRouteArgs>();
      return _i24.SubscriptionStatusScreenWrapper(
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
    this.module = const _i25.SubscriptionStatusDiModule(),
  });

  final _i30.Key? key;

  final bool isPro;

  final _i25.SubscriptionStatusDiModule module;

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
/// [_i26.UpgradePlanScreenWrapper]
class UpgradePlanScreenRoute
    extends _i29.PageRouteInfo<UpgradePlanScreenRouteArgs> {
  UpgradePlanScreenRoute({
    _i30.Key? key,
    _i25.SubscriptionPlanDiModule module =
        const _i25.SubscriptionPlanDiModule(),
    List<_i29.PageRouteInfo>? children,
  }) : super(
          UpgradePlanScreenRoute.name,
          args: UpgradePlanScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'UpgradePlanScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<UpgradePlanScreenRouteArgs>(
        orElse: () => const UpgradePlanScreenRouteArgs(),
      );
      return _i26.UpgradePlanScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class UpgradePlanScreenRouteArgs {
  const UpgradePlanScreenRouteArgs({
    this.key,
    this.module = const _i25.SubscriptionPlanDiModule(),
  });

  final _i30.Key? key;

  final _i25.SubscriptionPlanDiModule module;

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
/// [_i27.VerifyOtpScreenWrapper]
class VerifyOtpScreenRoute
    extends _i29.PageRouteInfo<VerifyOtpScreenRouteArgs> {
  VerifyOtpScreenRoute({
    required String email,
    _i10.ForgotPasswordDiModule module = const _i10.ForgotPasswordDiModule(),
    _i30.Key? key,
    List<_i29.PageRouteInfo>? children,
  }) : super(
          VerifyOtpScreenRoute.name,
          args:
              VerifyOtpScreenRouteArgs(email: email, module: module, key: key),
          initialChildren: children,
        );

  static const String name = 'VerifyOtpScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VerifyOtpScreenRouteArgs>();
      return _i27.VerifyOtpScreenWrapper(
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
    this.module = const _i10.ForgotPasswordDiModule(),
    this.key,
  });

  final String email;

  final _i10.ForgotPasswordDiModule module;

  final _i30.Key? key;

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
/// [_i28.WorkStudyScreenWrapper]
class WorkStudyScreenRoute
    extends _i29.PageRouteInfo<WorkStudyScreenRouteArgs> {
  WorkStudyScreenRoute({
    _i30.Key? key,
    _i4.ActivitiesDiModule module = const _i4.ActivitiesDiModule(),
    List<_i29.PageRouteInfo>? children,
  }) : super(
          WorkStudyScreenRoute.name,
          args: WorkStudyScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'WorkStudyScreenRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WorkStudyScreenRouteArgs>(
        orElse: () => const WorkStudyScreenRouteArgs(),
      );
      return _i28.WorkStudyScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class WorkStudyScreenRouteArgs {
  const WorkStudyScreenRouteArgs({
    this.key,
    this.module = const _i4.ActivitiesDiModule(),
  });

  final _i30.Key? key;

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
