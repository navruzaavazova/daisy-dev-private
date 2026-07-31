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
///
/// [refreshSignal] — любой [Listenable] (например `ValueNotifier`), по тику
/// которого бейдж перезапрашивает счётчик, не пересоздавая свой скоуп. Экран
/// дёргает его в своём resume-хуке (`Updater.onResume`), чтобы после возврата
/// со списка уведомлений цифра обновилась.
class UnreadCountBadge extends StatelessWidget {
  const UnreadCountBadge({
    super.key,
    this.module = const UnreadCountDiModule(),
    this.onTap,
    this.builder,
    this.refreshSignal,
  });

  final UnreadCountDiModule module;
  final VoidCallback? onTap;
  final Widget Function(BuildContext context, int count)? builder;
  final Listenable? refreshSignal;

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
            child: _UnreadCountView(
              onTap: onTap,
              builder: builder,
              refreshSignal: refreshSignal,
            ),
          );
        },
      ),
    );
  }
}

/// Внутренний слой: живёт уже под [BlocProvider], поэтому может подписаться на
/// [refreshSignal] и адресно перезапросить счётчик у своего блока.
class _UnreadCountView extends StatefulWidget {
  const _UnreadCountView({
    required this.onTap,
    required this.builder,
    required this.refreshSignal,
  });

  final VoidCallback? onTap;
  final Widget Function(BuildContext context, int count)? builder;
  final Listenable? refreshSignal;

  @override
  State<_UnreadCountView> createState() => _UnreadCountViewState();
}

class _UnreadCountViewState extends State<_UnreadCountView> {
  @override
  void initState() {
    super.initState();
    widget.refreshSignal?.addListener(_refetch);
  }

  @override
  void didUpdateWidget(_UnreadCountView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshSignal != widget.refreshSignal) {
      oldWidget.refreshSignal?.removeListener(_refetch);
      widget.refreshSignal?.addListener(_refetch);
    }
  }

  @override
  void dispose() {
    widget.refreshSignal?.removeListener(_refetch);
    super.dispose();
  }

  void _refetch() =>
      context.read<UnreadCountBloc>().add(const FetchUnreadCountEvent());

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UnreadCountBloc, UnreadCountState>(
      builder: (context, state) {
        return widget.builder?.call(context, state.count) ??
            _UnreadCountBell(
              count: state.count,
              onTap: widget.onTap,
            );
      },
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
          Assets.icons.workNotificationRed.svg(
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
