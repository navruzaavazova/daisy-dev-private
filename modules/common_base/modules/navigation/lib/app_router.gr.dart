// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auth/auth.dart' as _i5;
import 'package:auto_route/auto_route.dart' as _i10;
import 'package:flutter/material.dart' as _i11;
import 'package:navigation/wrappers/auth_wrappers/forgot_password_screen_wrapper.dart'
    as _i1;
import 'package:navigation/wrappers/auth_wrappers/home_screen_wrapper.dart'
    as _i2;
import 'package:navigation/wrappers/auth_wrappers/reset_password_screen_wrapper.dart'
    as _i3;
import 'package:navigation/wrappers/auth_wrappers/sign_in_screen_wrapper.dart'
    as _i4;
import 'package:navigation/wrappers/auth_wrappers/sign_up_screen_wrapper.dart'
    as _i6;
import 'package:navigation/wrappers/auth_wrappers/start_screen_wrapper.dart'
    as _i8;
import 'package:navigation/wrappers/auth_wrappers/verify_otp_screen_wrapper.dart'
    as _i9;
import 'package:navigation/wrappers/splash_screen_wrapper.dart' as _i7;

/// generated route for
/// [_i1.ForgotPasswordScreenWrapper]
class ForgotPasswordScreenRoute extends _i10.PageRouteInfo<void> {
  const ForgotPasswordScreenRoute({List<_i10.PageRouteInfo>? children})
      : super(ForgotPasswordScreenRoute.name, initialChildren: children);

  static const String name = 'ForgotPasswordScreenRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i1.ForgotPasswordScreenWrapper();
    },
  );
}

/// generated route for
/// [_i2.HomeScreenWrapper]
class HomeScreenRoute extends _i10.PageRouteInfo<void> {
  const HomeScreenRoute({List<_i10.PageRouteInfo>? children})
      : super(HomeScreenRoute.name, initialChildren: children);

  static const String name = 'HomeScreenRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i2.HomeScreenWrapper();
    },
  );
}

/// generated route for
/// [_i3.ResetPasswordScreenWrapper]
class ResetPasswordScreenRoute extends _i10.PageRouteInfo<void> {
  const ResetPasswordScreenRoute({List<_i10.PageRouteInfo>? children})
      : super(ResetPasswordScreenRoute.name, initialChildren: children);

  static const String name = 'ResetPasswordScreenRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i3.ResetPasswordScreenWrapper();
    },
  );
}

/// generated route for
/// [_i4.SignInScreenWrapper]
class SignInScreenRoute extends _i10.PageRouteInfo<SignInScreenRouteArgs> {
  SignInScreenRoute({
    _i11.Key? key,
    _i5.SignInDiModule module = const _i5.SignInDiModule(),
    List<_i10.PageRouteInfo>? children,
  }) : super(
          SignInScreenRoute.name,
          args: SignInScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SignInScreenRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignInScreenRouteArgs>(
        orElse: () => const SignInScreenRouteArgs(),
      );
      return _i4.SignInScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SignInScreenRouteArgs {
  const SignInScreenRouteArgs({
    this.key,
    this.module = const _i5.SignInDiModule(),
  });

  final _i11.Key? key;

  final _i5.SignInDiModule module;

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
/// [_i6.SignUpScreenWrapper]
class SignUpScreenRoute extends _i10.PageRouteInfo<SignUpScreenRouteArgs> {
  SignUpScreenRoute({
    _i11.Key? key,
    _i5.SignUpDiModule module = const _i5.SignUpDiModule(),
    List<_i10.PageRouteInfo>? children,
  }) : super(
          SignUpScreenRoute.name,
          args: SignUpScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SignUpScreenRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignUpScreenRouteArgs>(
        orElse: () => const SignUpScreenRouteArgs(),
      );
      return _i6.SignUpScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SignUpScreenRouteArgs {
  const SignUpScreenRouteArgs({
    this.key,
    this.module = const _i5.SignUpDiModule(),
  });

  final _i11.Key? key;

  final _i5.SignUpDiModule module;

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
/// [_i7.SplashScreenWrapper]
class SplashScreenRoute extends _i10.PageRouteInfo<void> {
  const SplashScreenRoute({List<_i10.PageRouteInfo>? children})
      : super(SplashScreenRoute.name, initialChildren: children);

  static const String name = 'SplashScreenRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i7.SplashScreenWrapper();
    },
  );
}

/// generated route for
/// [_i8.StartScreenWrapper]
class StartScreenRoute extends _i10.PageRouteInfo<void> {
  const StartScreenRoute({List<_i10.PageRouteInfo>? children})
      : super(StartScreenRoute.name, initialChildren: children);

  static const String name = 'StartScreenRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i8.StartScreenWrapper();
    },
  );
}

/// generated route for
/// [_i9.VerifyOtpScreenWrapper]
class VerifyOtpScreenRoute
    extends _i10.PageRouteInfo<VerifyOtpScreenRouteArgs> {
  VerifyOtpScreenRoute({
    required String email,
    _i11.Key? key,
    List<_i10.PageRouteInfo>? children,
  }) : super(
          VerifyOtpScreenRoute.name,
          args: VerifyOtpScreenRouteArgs(email: email, key: key),
          initialChildren: children,
        );

  static const String name = 'VerifyOtpScreenRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VerifyOtpScreenRouteArgs>();
      return _i9.VerifyOtpScreenWrapper(email: args.email, key: args.key);
    },
  );
}

class VerifyOtpScreenRouteArgs {
  const VerifyOtpScreenRouteArgs({required this.email, this.key});

  final String email;

  final _i11.Key? key;

  @override
  String toString() {
    return 'VerifyOtpScreenRouteArgs{email: $email, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! VerifyOtpScreenRouteArgs) return false;
    return email == other.email && key == other.key;
  }

  @override
  int get hashCode => email.hashCode ^ key.hashCode;
}
