import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:notification/notification.dart';

// TEMP: бэк пока отдаёт пустой список, а посмотреть вёрстку списка нужно.
// Выключить флаг (и удалить [_previewGroups]) сразу, как уведомления начнут
// приходить с сервера.
const bool _usePreviewNotifications = true;

/// Демонстрационные данные: непрочитанное и прочитанное уведомления, чтобы
/// оба состояния тайла были видны на одном экране.
List<NotificationGroupModel> _previewGroups() {
  final now = DateTime.now();

  return [
    NotificationGroupModel(
      key: 'today',
      items: [
        NotificationModel(
          id: 'preview-1',
          category: NotificationCategory.reminder,
          title: 'Time to relax',
          subtitle: 'You have not logged any rest today. A short walk counts.',
          createdAt: now.subtract(const Duration(hours: 1)),
          isRead: false,
        ),
        NotificationModel(
          id: 'preview-2',
          category: NotificationCategory.insight,
          title: 'Weekly goal reached',
          subtitle: 'You relaxed 10 hr this week — that is your full goal.',
          createdAt: now.subtract(const Duration(hours: 5)),
          isRead: true,
        ),
      ],
    ),
  ];
}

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

  /// Ключ группы приходит с бэка; всё, что не из известного набора, — это уже
  /// готовая к показу дата, переводить её нечем.
  String _groupTitle(BuildContext context, NotificationGroupModel group) {
    final locale = context.notificationLocale;
    return switch (group.key) {
      'today' => locale.groupToday,
      'yesterday' => locale.groupYesterday,
      'earlier' => locale.groupEarlier,
      _ => group.date ?? group.key,
    };
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final locale = context.notificationLocale;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: MainTopBar(
        title: locale.notifications,
        onBackPressed: () => widget.router.back(context),
      ),
      body: SafeArea(
        top: false,
        child: BlocConsumer<NotificationsBloc, NotificationsState>(
          listenWhen: (prev, next) => prev.error != next.error && !next.isEmpty,
          listener: (context, state) {
            // Ошибка догрузки следующей страницы — контент уже на экране,
            // показываем снек с ретраем (как в work_study).
            final failure = state.error;
            if (failure != null && !state.isEmpty) {
              context.showFailureSnackBar(
                failure,
                action: SnackBarAction(
                  label: context.notificationLocale.retry,
                  onPressed: () => context.read<NotificationsBloc>().add(const LoadMoreNotificationsEvent()),
                ),
              );
            }
          },
          builder: (context, state) {
            final showInitialSpinner = state.status.isLoading;
            final showFullError = state.status.isError && state.isEmpty;
            // TEMP: подменяем пустую выдачу демо-данными — см. флаг выше.
            final isPreview = _usePreviewNotifications && state.isEmpty && !showInitialSpinner && !showFullError;
            final groups = isPreview ? _previewGroups() : state.groups;

            return RefreshIndicator(
              onRefresh: _refresh,
              child: CustomScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  if (showInitialSpinner)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (showFullError)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: _NotificationsMessage(
                        message: state.error?.toUserMessage() ?? locale.notificationsLoadError,
                        onRetry: () => _fetch(),
                      ),
                    )
                  else if (state.isEmpty && !isPreview)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: _NotificationsMessage(
                        message: locale.noNotificationsYet,
                      ),
                    )
                  else ...[
                    for (final (index, group) in groups.indexed) ...[
                      SliverPadding(
                        padding: EdgeInsets.only(
                          top: 5.h,
                          bottom: 10.h,
                          left: 26.w,
                          right: 26.w,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                _groupTitle(context, group),
                                style: textStyle.heading.sbHead20,
                              ),
                              // «Прочитать всё» живёт в строке первой группы:
                              // отдельный ряд над списком съедал вертикаль и
                              // висел ни к чему не привязанным.
                              if (index == 0 && (state.unreadCount > 0 || isPreview))
                                _MarkAllReadRow(
                                  onTap: () => context.read<NotificationsBloc>().add(
                                        MarkAllNotificationsReadEvent(
                                          category: widget.category,
                                        ),
                                      ),
                                ),
                            ],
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
                    if (state.isLoadingMore) const SliverToBoxAdapter(child: _TrailingLoader()),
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

/// «Пометить всё прочитанным». Держим в теле списка, а не в топбаре —
/// [MainTopBar] остаётся чистым, как на work-экране.
///
/// Собственного выравнивания нет: виджет стоит в [Row] заголовка первой
/// группы, позицию задаёт он.
class _MarkAllReadRow extends StatelessWidget {
  const _MarkAllReadRow({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Text(
        context.notificationLocale.markAllRead,
        style: textStyle.body.sfRBody14.copyWith(
          color: color.textColors.textBrand900,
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
              TextButton(
                onPressed: onRetry,
                child: Text(context.notificationLocale.retry),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
