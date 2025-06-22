// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i4;
import 'package:navigation/wrappers/sign_in_screen_wrapper.dart' as _i1;
import 'package:navigation/wrappers/sign_up_screen_wrapper.dart' as _i2;
import 'package:navigation/wrappers/splash_screen_wrapper.dart' as _i3;

/// generated route for
/// [_i1.SignInScreenWrapper]
class SignInScreenRoute extends _i4.PageRouteInfo<void> {
  const SignInScreenRoute({List<_i4.PageRouteInfo>? children})
      : super(SignInScreenRoute.name, initialChildren: children);

  static const String name = 'SignInScreenRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i1.SignInScreenWrapper();
    },
  );
}

/// generated route for
/// [_i2.SignUpScreenWrapper]
class SignUpScreenRoute extends _i4.PageRouteInfo<void> {
  const SignUpScreenRoute({List<_i4.PageRouteInfo>? children})
      : super(SignUpScreenRoute.name, initialChildren: children);

  static const String name = 'SignUpScreenRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i2.SignUpScreenWrapper();
    },
  );
}

/// generated route for
/// [_i3.SplashScreenWrapper]
class SplashScreenRoute extends _i4.PageRouteInfo<void> {
  const SplashScreenRoute({List<_i4.PageRouteInfo>? children})
      : super(SplashScreenRoute.name, initialChildren: children);

  static const String name = 'SplashScreenRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i3.SplashScreenWrapper();
    },
  );
}
