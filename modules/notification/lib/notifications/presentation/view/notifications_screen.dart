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
  static const int _pageSize = 20;

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _fetch();
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _fetch({bool isRefresh = false}) {
    context.read<NotificationsBloc>().add(
          FetchNotificationsEvent(
            category: widget.category,
            limit: _pageSize,
            tz: widget.tz,
            isRefresh: isRefresh,
          ),
        );
  }

  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
      context.read<NotificationsBloc>().add(const LoadMoreNotificationsEvent());
    }
  }

  Future<void> _refresh() async => _fetch(isRefresh: true);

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

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: MainTopBar(
        title: 'Notifications',
        onBackPressed: () => widget.router.back(context),
      ),
      body: SafeArea(
        top: false,
        child: BlocConsumer<NotificationsBloc, NotificationsState>(
          listenWhen: (prev, next) =>
              prev.error != next.error && !next.isEmpty,
          listener: (context, state) {
            // Ошибка догрузки следующей страницы — контент уже на экране,
            // показываем снек с ретраем (как в work_study).
            final failure = state.error;
            if (failure != null && !state.isEmpty) {
              context.showFailureSnackBar(
                failure,
                action: SnackBarAction(
                  label: 'Retry',
                  onPressed: () => context
                      .read<NotificationsBloc>()
                      .add(const LoadMoreNotificationsEvent()),
                ),
              );
            }
          },
          builder: (context, state) {
            final showInitialSpinner = state.status.isLoading;
            final showFullError = state.status.isError && state.isEmpty;

            return RefreshIndicator(
              onRefresh: _refresh,
              child: CustomScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  if (state.unreadCount > 0)
                    SliverPadding(
                      padding: EdgeInsets.only(
                        top: 20.h,
                        left: 26.w,
                        right: 26.w,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: _MarkAllReadRow(
                          onTap: () => context.read<NotificationsBloc>().add(
                                MarkAllNotificationsReadEvent(
                                  category: widget.category,
                                ),
                              ),
                        ),
                      ),
                    ),
                  if (showInitialSpinner)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (showFullError)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: _NotificationsMessage(
                        message: state.error?.toUserMessage() ??
                            "Couldn't load notifications.",
                        onRetry: () => _fetch(),
                      ),
                    )
                  else if (state.isEmpty)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: _NotificationsMessage(
                        message: 'No notifications yet.',
                      ),
                    )
                  else ...[
                    for (final group in state.groups) ...[
                      SliverPadding(
                        padding: EdgeInsets.only(
                          top: 20.h,
                          bottom: 10.h,
                          left: 26.w,
                          right: 26.w,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Text(
                            _groupTitle(group),
                            style: textStyle.heading.sbHead20,
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: EdgeInsets.symmetric(horizontal: 26.w),
                        sliver: SliverList.builder(
                          itemCount: group.items.length,
                          itemBuilder: (_, i) {
                            final notification = group.items[i];
                            return Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: NotificationTile(
                                notification: notification,
                                onTap: () => _onNotificationTap(notification),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                    if (state.isLoadingMore)
                      const SliverToBoxAdapter(child: _TrailingLoader()),
                    SliverPadding(padding: EdgeInsets.only(bottom: 24.h)),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Right-aligned «пометить всё прочитанным». Держим в теле списка, а не в
/// топбаре — [MainTopBar] остаётся чистым, как на work-экране.
class _MarkAllReadRow extends StatelessWidget {
  const _MarkAllReadRow({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;

    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Text(
          'Mark all read',
          style: textStyle.body.sfRBody14.copyWith(
            color: color.button.bgPrimary,
          ),
        ),
      ),
    );
  }
}

/// Bottom-of-list spinner while the next cursor page loads.
class _TrailingLoader extends StatelessWidget {
  const _TrailingLoader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: const Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    );
  }
}

/// Centered empty/error copy. With [onRetry] renders a Retry button —
/// mirrors work_study's `TaskEmptyView`/`TaskErrorView`.
class _NotificationsMessage extends StatelessWidget {
  const _NotificationsMessage({
    required this.message,
    this.onRetry,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: textStyle.body.sfRBody14.copyWith(
                color: color.textColors.textGrey900,
              ),
            ),
            if (onRetry != null) ...[
              SizedBox(height: 12.h),
              TextButton(onPressed: onRetry, child: const Text('Retry')),
            ],
          ],
        ),
      ),
    );
  }
}
