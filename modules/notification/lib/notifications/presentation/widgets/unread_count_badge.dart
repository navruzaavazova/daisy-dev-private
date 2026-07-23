import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:notification/notification.dart';

/// Самодостаточный счётчик непрочитанных уведомлений.
///
/// Поднимает собственный DI-скоуп ([UnreadCountDiModule]) и свой блок, поэтому
/// вставляется в любой экран одной строкой и не требует ни регистрации в
/// глобальном DI, ни `BlocProvider` снаружи:
///
/// ```dart
/// UnreadCountBadge(
///   onTap: () => context.router.push(const NotificationsScreenRoute()),
/// )
/// ```
///
/// Если нужна своя отрисовка — передайте [builder], он получит текущий счётчик.
class UnreadCountBadge extends StatelessWidget {
  const UnreadCountBadge({
    super.key,
    this.module = const UnreadCountDiModule(),
    this.onTap,
    this.builder,
  });

  final UnreadCountDiModule module;
  final VoidCallback? onTap;
  final Widget Function(BuildContext context, int count)? builder;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<UnreadCountBloc>(
        create: (_) =>
            module.get<UnreadCountBloc>()..add(const FetchUnreadCountEvent()),
        builder: (_, bloc) {
          return BlocProvider<UnreadCountBloc>(
            create: (_) => bloc,
            child: BlocBuilder<UnreadCountBloc, UnreadCountState>(
              builder: (context, state) {
                return builder?.call(context, state.count) ??
                    _UnreadCountBell(
                      count: state.count,
                      onTap: onTap,
                    );
              },
            ),
          );
        },
      ),
    );
  }
}

class _UnreadCountBell extends StatelessWidget {
  const _UnreadCountBell({
    required this.count,
    this.onTap,
  });

  final int count;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Assets.icons.icBell.svg(
            width: 22.w,
            height: 22.h,
          ),
          if (count > 0)
            Positioned(
              right: -6.w,
              top: -4.h,
              child: Container(
                constraints: BoxConstraints(minWidth: 16.w),
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: colors.textColors.textFireOral,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  count > 99 ? '99+' : '$count',
                  textAlign: TextAlign.center,
                  style: textStyles.body.rBody9.copyWith(
                    color: colors.textColors.textWhite,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
