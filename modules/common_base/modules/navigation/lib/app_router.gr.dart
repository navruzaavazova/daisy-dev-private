// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:account/account.dart' as _i2;
import 'package:auth/auth.dart' as _i6;
import 'package:auto_route/auto_route.dart' as _i24;
import 'package:flutter/material.dart' as _i25;
import 'package:navigation/wrappers/account_options_screen_wrapper.dart' as _i1;
import 'package:navigation/wrappers/auth_wrappers/email_sent_screen_wrapper.dart'
    as _i3;
import 'package:navigation/wrappers/auth_wrappers/forgot_password_screen_wrapper.dart'
    as _i5;
import 'package:navigation/wrappers/auth_wrappers/reset_password_screen_wrapper.dart'
    as _i15;
import 'package:navigation/wrappers/auth_wrappers/sign_in_screen_wrapper.dart'
    as _i16;
import 'package:navigation/wrappers/auth_wrappers/sign_up_screen_wrapper.dart'
    as _i17;
import 'package:navigation/wrappers/auth_wrappers/start_screen_wrapper.dart'
    as _i19;
import 'package:navigation/wrappers/auth_wrappers/verify_otp_screen_wrapper.dart'
    as _i22;
import 'package:navigation/wrappers/family_screen_wrapper.dart' as _i4;
import 'package:navigation/wrappers/health_screen_wrapper.dart' as _i7;
import 'package:navigation/wrappers/home_screen_wrapper.dart' as _i8;
import 'package:navigation/wrappers/leisure_activity_screen_wrapper.dart'
    as _i9;
import 'package:navigation/wrappers/leisure_screen_wrapper.dart' as _i10;
import 'package:navigation/wrappers/money_screen_wrapper.dart' as _i11;
import 'package:navigation/wrappers/money_transaction_screen_wrapper.dart'
    as _i12;
import 'package:navigation/wrappers/money_upcoming_screen_wrapper.dart' as _i13;
import 'package:navigation/wrappers/payment_result_screen_wrapper.dart' as _i14;
import 'package:navigation/wrappers/splash_screen_wrapper.dart' as _i18;
import 'package:navigation/wrappers/subscription_status_screen_wrapper.dart'
    as _i20;
import 'package:navigation/wrappers/upgrade_plan_screen_wrapper.dart' as _i21;
import 'package:navigation/wrappers/work_study_screen_wrapper.dart' as _i23;

/// generated route for
/// [_i1.AccountOptionsScreenWrapper]
class AccountOptionsScreenRoute
    extends _i24.PageRouteInfo<AccountOptionsScreenRouteArgs> {
  AccountOptionsScreenRoute({
    _i25.Key? key,
    _i2.AccountOptionsDiModule module = const _i2.AccountOptionsDiModule(),
    List<_i24.PageRouteInfo>? children,
  }) : super(
          AccountOptionsScreenRoute.name,
          args: AccountOptionsScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'AccountOptionsScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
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

  final _i25.Key? key;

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
/// [_i3.EmailSentScreenWrapper]
class EmailSentScreenRoute extends _i24.PageRouteInfo<void> {
  const EmailSentScreenRoute({List<_i24.PageRouteInfo>? children})
      : super(EmailSentScreenRoute.name, initialChildren: children);

  static const String name = 'EmailSentScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      return const _i3.EmailSentScreenWrapper();
    },
  );
}

/// generated route for
/// [_i4.FamilyScreenWrapper]
class FamilyScreenRoute extends _i24.PageRouteInfo<void> {
  const FamilyScreenRoute({List<_i24.PageRouteInfo>? children})
      : super(FamilyScreenRoute.name, initialChildren: children);

  static const String name = 'FamilyScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      return const _i4.FamilyScreenWrapper();
    },
  );
}

/// generated route for
/// [_i5.ForgotPasswordScreenWrapper]
class ForgotPasswordScreenRoute
    extends _i24.PageRouteInfo<ForgotPasswordScreenRouteArgs> {
  ForgotPasswordScreenRoute({
    _i25.Key? key,
    _i6.ForgotPasswordDiModule module = const _i6.ForgotPasswordDiModule(),
    List<_i24.PageRouteInfo>? children,
  }) : super(
          ForgotPasswordScreenRoute.name,
          args: ForgotPasswordScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'ForgotPasswordScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ForgotPasswordScreenRouteArgs>(
        orElse: () => const ForgotPasswordScreenRouteArgs(),
      );
      return _i5.ForgotPasswordScreenWrapper(
        key: args.key,
        module: args.module,
      );
    },
  );
}

class ForgotPasswordScreenRouteArgs {
  const ForgotPasswordScreenRouteArgs({
    this.key,
    this.module = const _i6.ForgotPasswordDiModule(),
  });

  final _i25.Key? key;

  final _i6.ForgotPasswordDiModule module;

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
/// [_i7.HealthScreenWrapper]
class HealthScreenRoute extends _i24.PageRouteInfo<void> {
  const HealthScreenRoute({List<_i24.PageRouteInfo>? children})
      : super(HealthScreenRoute.name, initialChildren: children);

  static const String name = 'HealthScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      return const _i7.HealthScreenWrapper();
    },
  );
}

/// generated route for
/// [_i8.HomeScreenWrapper]
class HomeScreenRoute extends _i24.PageRouteInfo<void> {
  const HomeScreenRoute({List<_i24.PageRouteInfo>? children})
      : super(HomeScreenRoute.name, initialChildren: children);

  static const String name = 'HomeScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      return const _i8.HomeScreenWrapper();
    },
  );
}

/// generated route for
/// [_i9.LeisureActivityScreenWrapper]
class LeisureActivityScreenRoute extends _i24.PageRouteInfo<void> {
  const LeisureActivityScreenRoute({List<_i24.PageRouteInfo>? children})
      : super(LeisureActivityScreenRoute.name, initialChildren: children);

  static const String name = 'LeisureActivityScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      return const _i9.LeisureActivityScreenWrapper();
    },
  );
}

/// generated route for
/// [_i10.LeisureScreenWrapper]
class LeisureScreenRoute extends _i24.PageRouteInfo<void> {
  const LeisureScreenRoute({List<_i24.PageRouteInfo>? children})
      : super(LeisureScreenRoute.name, initialChildren: children);

  static const String name = 'LeisureScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      return const _i10.LeisureScreenWrapper();
    },
  );
}

/// generated route for
/// [_i11.MoneyScreenWrapper]
class MoneyScreenRoute extends _i24.PageRouteInfo<void> {
  const MoneyScreenRoute({List<_i24.PageRouteInfo>? children})
      : super(MoneyScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      return const _i11.MoneyScreenWrapper();
    },
  );
}

/// generated route for
/// [_i12.MoneyTransactionScreenWrapper]
class MoneyTransactionScreenRoute extends _i24.PageRouteInfo<void> {
  const MoneyTransactionScreenRoute({List<_i24.PageRouteInfo>? children})
      : super(MoneyTransactionScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyTransactionScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      return const _i12.MoneyTransactionScreenWrapper();
    },
  );
}

/// generated route for
/// [_i13.MoneyUpcomingScreenWrapper]
class MoneyUpcomingScreenRoute extends _i24.PageRouteInfo<void> {
  const MoneyUpcomingScreenRoute({List<_i24.PageRouteInfo>? children})
      : super(MoneyUpcomingScreenRoute.name, initialChildren: children);

  static const String name = 'MoneyUpcomingScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      return const _i13.MoneyUpcomingScreenWrapper();
    },
  );
}

/// generated route for
/// [_i14.PaymentResultScreenWrapper]
class PaymentResultScreenRoute
    extends _i24.PageRouteInfo<PaymentResultScreenRouteArgs> {
  PaymentResultScreenRoute({
    _i25.Key? key,
    required bool isSuccess,
    List<_i24.PageRouteInfo>? children,
  }) : super(
          PaymentResultScreenRoute.name,
          args: PaymentResultScreenRouteArgs(key: key, isSuccess: isSuccess),
          initialChildren: children,
        );

  static const String name = 'PaymentResultScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentResultScreenRouteArgs>();
      return _i14.PaymentResultScreenWrapper(
        key: args.key,
        isSuccess: args.isSuccess,
      );
    },
  );
}

class PaymentResultScreenRouteArgs {
  const PaymentResultScreenRouteArgs({this.key, required this.isSuccess});

  final _i25.Key? key;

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
/// [_i15.ResetPasswordScreenWrapper]
class ResetPasswordScreenRoute
    extends _i24.PageRouteInfo<ResetPasswordScreenRouteArgs> {
  ResetPasswordScreenRoute({
    _i25.Key? key,
    required String email,
    required String otp,
    _i6.ForgotPasswordDiModule module = const _i6.ForgotPasswordDiModule(),
    List<_i24.PageRouteInfo>? children,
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

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResetPasswordScreenRouteArgs>();
      return _i15.ResetPasswordScreenWrapper(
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
    this.module = const _i6.ForgotPasswordDiModule(),
  });

  final _i25.Key? key;

  final String email;

  final String otp;

  final _i6.ForgotPasswordDiModule module;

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
/// [_i16.SignInScreenWrapper]
class SignInScreenRoute extends _i24.PageRouteInfo<SignInScreenRouteArgs> {
  SignInScreenRoute({
    _i25.Key? key,
    _i6.SignInDiModule module = const _i6.SignInDiModule(),
    List<_i24.PageRouteInfo>? children,
  }) : super(
          SignInScreenRoute.name,
          args: SignInScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SignInScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignInScreenRouteArgs>(
        orElse: () => const SignInScreenRouteArgs(),
      );
      return _i16.SignInScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SignInScreenRouteArgs {
  const SignInScreenRouteArgs({
    this.key,
    this.module = const _i6.SignInDiModule(),
  });

  final _i25.Key? key;

  final _i6.SignInDiModule module;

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
/// [_i17.SignUpScreenWrapper]
class SignUpScreenRoute extends _i24.PageRouteInfo<SignUpScreenRouteArgs> {
  SignUpScreenRoute({
    _i25.Key? key,
    _i6.SignUpDiModule module = const _i6.SignUpDiModule(),
    List<_i24.PageRouteInfo>? children,
  }) : super(
          SignUpScreenRoute.name,
          args: SignUpScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SignUpScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignUpScreenRouteArgs>(
        orElse: () => const SignUpScreenRouteArgs(),
      );
      return _i17.SignUpScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SignUpScreenRouteArgs {
  const SignUpScreenRouteArgs({
    this.key,
    this.module = const _i6.SignUpDiModule(),
  });

  final _i25.Key? key;

  final _i6.SignUpDiModule module;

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
/// [_i18.SplashScreenWrapper]
class SplashScreenRoute extends _i24.PageRouteInfo<SplashScreenRouteArgs> {
  SplashScreenRoute({
    _i25.Key? key,
    _i6.SplashDiModule module = const _i6.SplashDiModule(),
    List<_i24.PageRouteInfo>? children,
  }) : super(
          SplashScreenRoute.name,
          args: SplashScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SplashScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SplashScreenRouteArgs>(
        orElse: () => const SplashScreenRouteArgs(),
      );
      return _i18.SplashScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SplashScreenRouteArgs {
  const SplashScreenRouteArgs({
    this.key,
    this.module = const _i6.SplashDiModule(),
  });

  final _i25.Key? key;

  final _i6.SplashDiModule module;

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
/// [_i19.StartScreenWrapper]
class StartScreenRoute extends _i24.PageRouteInfo<void> {
  const StartScreenRoute({List<_i24.PageRouteInfo>? children})
      : super(StartScreenRoute.name, initialChildren: children);

  static const String name = 'StartScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      return const _i19.StartScreenWrapper();
    },
  );
}

/// generated route for
/// [_i20.SubscriptionStatusScreenWrapper]
class SubscriptionStatusScreenRoute
    extends _i24.PageRouteInfo<SubscriptionStatusScreenRouteArgs> {
  SubscriptionStatusScreenRoute({
    _i25.Key? key,
    required bool isPro,
    List<_i24.PageRouteInfo>? children,
  }) : super(
          SubscriptionStatusScreenRoute.name,
          args: SubscriptionStatusScreenRouteArgs(key: key, isPro: isPro),
          initialChildren: children,
        );

  static const String name = 'SubscriptionStatusScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SubscriptionStatusScreenRouteArgs>();
      return _i20.SubscriptionStatusScreenWrapper(
        key: args.key,
        isPro: args.isPro,
      );
    },
  );
}

class SubscriptionStatusScreenRouteArgs {
  const SubscriptionStatusScreenRouteArgs({this.key, required this.isPro});

  final _i25.Key? key;

  final bool isPro;

  @override
  String toString() {
    return 'SubscriptionStatusScreenRouteArgs{key: $key, isPro: $isPro}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SubscriptionStatusScreenRouteArgs) return false;
    return key == other.key && isPro == other.isPro;
  }

  @override
  int get hashCode => key.hashCode ^ isPro.hashCode;
}

/// generated route for
/// [_i21.UpgradePlanScreenWrapper]
class UpgradePlanScreenRoute extends _i24.PageRouteInfo<void> {
  const UpgradePlanScreenRoute({List<_i24.PageRouteInfo>? children})
      : super(UpgradePlanScreenRoute.name, initialChildren: children);

  static const String name = 'UpgradePlanScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      return const _i21.UpgradePlanScreenWrapper();
    },
  );
}

/// generated route for
/// [_i22.VerifyOtpScreenWrapper]
class VerifyOtpScreenRoute
    extends _i24.PageRouteInfo<VerifyOtpScreenRouteArgs> {
  VerifyOtpScreenRoute({
    required String email,
    _i6.ForgotPasswordDiModule module = const _i6.ForgotPasswordDiModule(),
    _i25.Key? key,
    List<_i24.PageRouteInfo>? children,
  }) : super(
          VerifyOtpScreenRoute.name,
          args:
              VerifyOtpScreenRouteArgs(email: email, module: module, key: key),
          initialChildren: children,
        );

  static const String name = 'VerifyOtpScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VerifyOtpScreenRouteArgs>();
      return _i22.VerifyOtpScreenWrapper(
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
    this.module = const _i6.ForgotPasswordDiModule(),
    this.key,
  });

  final String email;

  final _i6.ForgotPasswordDiModule module;

  final _i25.Key? key;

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
/// [_i23.WorkStudyScreenWrapper]
class WorkStudyScreenRoute extends _i24.PageRouteInfo<void> {
  const WorkStudyScreenRoute({List<_i24.PageRouteInfo>? children})
      : super(WorkStudyScreenRoute.name, initialChildren: children);

  static const String name = 'WorkStudyScreenRoute';

  static _i24.PageInfo page = _i24.PageInfo(
    name,
    builder: (data) {
      return const _i23.WorkStudyScreenWrapper();
    },
  );
}
