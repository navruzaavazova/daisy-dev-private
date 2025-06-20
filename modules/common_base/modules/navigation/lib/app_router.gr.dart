// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i6;
import 'package:navigation/wrappers/home_screen_wrapper.dart' as _i1;
import 'package:navigation/wrappers/sign_in_screen_wrapper.dart' as _i2;
import 'package:navigation/wrappers/sign_up_screen_wrapper.dart' as _i3;
import 'package:navigation/wrappers/splash_screen_wrapper.dart' as _i4;
import 'package:navigation/wrappers/start_screen_wrapper.dart' as _i5;

/// generated route for
/// [_i1.HomeScreenWrapper]
class HomeScreenRoute extends _i6.PageRouteInfo<void> {
  const HomeScreenRoute({List<_i6.PageRouteInfo>? children})
      : super(HomeScreenRoute.name, initialChildren: children);

  static const String name = 'HomeScreenRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i1.HomeScreenWrapper();
    },
  );
}

/// generated route for
/// [_i2.SignInScreenWrapper]
class SignInScreenRoute extends _i6.PageRouteInfo<void> {
  const SignInScreenRoute({List<_i6.PageRouteInfo>? children})
      : super(SignInScreenRoute.name, initialChildren: children);

  static const String name = 'SignInScreenRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i2.SignInScreenWrapper();
    },
  );
}

/// generated route for
/// [_i3.SignUpScreenWrapper]
class SignUpScreenRoute extends _i6.PageRouteInfo<void> {
  const SignUpScreenRoute({List<_i6.PageRouteInfo>? children})
      : super(SignUpScreenRoute.name, initialChildren: children);

  static const String name = 'SignUpScreenRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i3.SignUpScreenWrapper();
    },
  );
}

/// generated route for
/// [_i4.SplashScreenWrapper]
class SplashScreenRoute extends _i6.PageRouteInfo<void> {
  const SplashScreenRoute({List<_i6.PageRouteInfo>? children})
      : super(SplashScreenRoute.name, initialChildren: children);

  static const String name = 'SplashScreenRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i4.SplashScreenWrapper();
    },
  );
}

/// generated route for
/// [_i5.StartScreenWrapper]
class StartScreenRoute extends _i6.PageRouteInfo<void> {
  const StartScreenRoute({List<_i6.PageRouteInfo>? children})
      : super(StartScreenRoute.name, initialChildren: children);

  static const String name = 'StartScreenRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i5.StartScreenWrapper();
    },
  );
}

/// generated route for
/// [_i4.StartScreenWrapper]
class StartScreenRoute extends _i5.PageRouteInfo<void> {
  const StartScreenRoute({List<_i5.PageRouteInfo>? children})
      : super(StartScreenRoute.name, initialChildren: children);

  static const String name = 'StartScreenRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i4.StartScreenWrapper();
    },
  );
}
