// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auth/auth.dart' as _i4;
import 'package:auto_route/auto_route.dart' as _i8;
import 'package:flutter/material.dart' as _i9;
import 'package:navigation/wrappers/forgot_password_screen_wrapper.dart' as _i1;
import 'package:navigation/wrappers/home_screen_wrapper.dart' as _i2;
import 'package:navigation/wrappers/sign_in_screen_wrapper.dart' as _i3;
import 'package:navigation/wrappers/sign_up_screen_wrapper.dart' as _i5;
import 'package:navigation/wrappers/splash_screen_wrapper.dart' as _i6;
import 'package:navigation/wrappers/start_screen_wrapper.dart' as _i7;

/// generated route for
/// [_i1.ForgotPasswordScreenWrapper]
class ForgotPasswordScreenRoute extends _i8.PageRouteInfo<void> {
  const ForgotPasswordScreenRoute({List<_i8.PageRouteInfo>? children})
      : super(ForgotPasswordScreenRoute.name, initialChildren: children);

  static const String name = 'ForgotPasswordScreenRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i1.ForgotPasswordScreenWrapper();
    },
  );
}

/// generated route for
/// [_i2.HomeScreenWrapper]
class HomeScreenRoute extends _i8.PageRouteInfo<void> {
  const HomeScreenRoute({List<_i8.PageRouteInfo>? children})
      : super(HomeScreenRoute.name, initialChildren: children);

  static const String name = 'HomeScreenRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i2.HomeScreenWrapper();
    },
  );
}

/// generated route for
/// [_i3.SignInScreenWrapper]
class SignInScreenRoute extends _i8.PageRouteInfo<SignInScreenRouteArgs> {
  SignInScreenRoute({
    _i9.Key? key,
    _i4.SignInDiModule module = const _i4.SignInDiModule(),
    List<_i8.PageRouteInfo>? children,
  }) : super(
          SignInScreenRoute.name,
          args: SignInScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SignInScreenRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignInScreenRouteArgs>(
        orElse: () => const SignInScreenRouteArgs(),
      );
      return _i3.SignInScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SignInScreenRouteArgs {
  const SignInScreenRouteArgs({
    this.key,
    this.module = const _i4.SignInDiModule(),
  });

  final _i9.Key? key;

  final _i4.SignInDiModule module;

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
/// [_i5.SignUpScreenWrapper]
class SignUpScreenRoute extends _i8.PageRouteInfo<SignUpScreenRouteArgs> {
  SignUpScreenRoute({
    _i9.Key? key,
    _i4.SignUpDiModule module = const _i4.SignUpDiModule(),
    List<_i8.PageRouteInfo>? children,
  }) : super(
          SignUpScreenRoute.name,
          args: SignUpScreenRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SignUpScreenRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignUpScreenRouteArgs>(
        orElse: () => const SignUpScreenRouteArgs(),
      );
      return _i5.SignUpScreenWrapper(key: args.key, module: args.module);
    },
  );
}

class SignUpScreenRouteArgs {
  const SignUpScreenRouteArgs({
    this.key,
    this.module = const _i4.SignUpDiModule(),
  });

  final _i9.Key? key;

  final _i4.SignUpDiModule module;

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
/// [_i6.SplashScreenWrapper]
class SplashScreenRoute extends _i8.PageRouteInfo<void> {
  const SplashScreenRoute({List<_i8.PageRouteInfo>? children})
      : super(SplashScreenRoute.name, initialChildren: children);

  static const String name = 'SplashScreenRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i6.SplashScreenWrapper();
    },
  );
}

/// generated route for
/// [_i7.StartScreenWrapper]
class StartScreenRoute extends _i8.PageRouteInfo<void> {
  const StartScreenRoute({List<_i8.PageRouteInfo>? children})
      : super(StartScreenRoute.name, initialChildren: children);

  static const String name = 'StartScreenRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i7.StartScreenWrapper();
    },
  );
}
