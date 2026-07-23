import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:notification/notification.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({
    required this.router,
    this.category,
    this.tz,
    super.key,
  });

  final NotificationsRouter router;

  /// Если задана — экран открывается уже отфильтрованным по категории.
  final NotificationCategory? category;

  /// IANA-таймзона (`Asia/Tashkent`) для группировки на бэке.
  /// `null` — бэк группирует по таймзоне профиля.
  final String? tz;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    context.read<NotificationsBloc>().add(
          FetchNotificationsEvent(
            category: widget.category,
            limit: _pageSize,
            tz: widget.tz,
          ),
        );
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  static const _pageSize = 20;

  void _onScroll() {
    final position = _scrollController.position;

    if (position.pixels >= position.maxScrollExtent - 200) {
      context.read<NotificationsBloc>().add(const LoadMoreNotificationsEvent());
    }
  }

  Future<void> _refresh() async {
    context.read<NotificationsBloc>().add(
          FetchNotificationsEvent(
            category: widget.category,
            limit: _pageSize,
            tz: widget.tz,
            isRefresh: true,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final asset = Assets.icons;

    return Scaffold(
      backgroundColor: colors.bgColors.bgDeepJungleGreen,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: colors.bgColors.bgWarmBlack,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => widget.router.back(context),
              child: asset.chevronLeft.svg(
                width: 17.w,
                height: 16.h,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 12.w),
              child: Text(
                'Notifications',
                style: textStyles.heading.sbHead20,
              ),
            ),
            const Spacer(),
            BlocBuilder<NotificationsBloc, NotificationsState>(
              buildWhen: (previous, current) =>
                  previous.unreadCount != current.unreadCount,
              builder: (context, state) {
                if (state.unreadCount == 0) return const SizedBox.shrink();

                return GestureDetector(
                  onTap: () => context.read<NotificationsBloc>().add(
                        MarkAllNotificationsReadEvent(
                          category: widget.category,
                        ),
                      ),
                  child: Text(
                    'Mark all read',
                    style: textStyles.body.rBody14.copyWith(
                      color: colors.containerColors.greenBorderColor,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: BlocBuilder<NotificationsBloc, NotificationsState>(
        builder: (context, state) {
          if (state.status.isLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: colors.button.bgSecondary,
              ),
            );
          }

          if (state.status.isError) {
            return _NotificationsMessage(
              icon: asset.unhappyMainIcon.svg(height: 118.h, width: 115.w),
              message: state.error?.message ?? 'Something went wrong.',
            );
          }

          if (state.status.isSuccess && state.isEmpty) {
            return RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                children: [
                  SizedBox(height: 80.h),
                  _NotificationsMessage(
                    icon: asset.mainIcon.svg(height: 118.h, width: 115.w),
                    message: 'No notifications yet',
                  ),
                ],
              ),
            );
          }

          if (!state.status.isSuccess) return const SizedBox.shrink();

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              controller: _scrollController,
              padding: EdgeInsets.only(
                top: 22.h,
                left: 10.w,
                right: 10.w,
                bottom: 20.h,
              ),
              children: [
                ...state.groups.map(
                  (group) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10.h,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 15.w, top: 10.h),
                        child: Text(
                          _groupTitle(group),
                          style: textStyles.body.sbBody16,
                        ),
                      ),
                      ...group.items.map(
                        (notification) => Padding(
                          padding: EdgeInsets.only(bottom: 10.h),
                          child: NotificationTile(
                            notification: notification,
                            onTap: () => _onNotificationTap(notification),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (state.isLoadingMore)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: Center(
                      child: CircularProgressIndicator(
                        color: colors.button.bgSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _onNotificationTap(NotificationModel notification) {
    if (!notification.isRead) {
      context.read<NotificationsBloc>().add(
            MarkNotificationReadEvent(id: notification.id),
          );
    }

    if (notification.deepLink case final deepLink?) {
      widget.router.openDeepLink(context, deepLink);
    }
  }

  String _groupTitle(NotificationGroupModel group) {
    return switch (group.key) {
      'today' => 'Today',
      'yesterday' => 'Yesterday',
      'earlier' => 'Earlier',
      _ => group.date ?? group.key,
    };
  }
}

class _NotificationsMessage extends StatelessWidget {
  const _NotificationsMessage({
    required this.icon,
    required this.message,
  });

  final Widget icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.themes.textStyles;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 25.h,
        children: [
          icon,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: textStyles.body.mBody24,
            ),
          ),
        ],
      ),
    );
  }
}
