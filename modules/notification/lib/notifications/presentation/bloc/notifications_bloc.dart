import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';

part 'notifications_event.dart';
part 'notifications_state.dart';
part 'notifications_bloc.freezed.dart';

class NotificationsBloc extends BaseBloc<NotificationsEvent, NotificationsState> {
  NotificationsBloc({
    required GetNotificationsUseCase getNotificationsUseCase,
    required MarkNotificationReadUseCase markNotificationReadUseCase,
    required MarkAllNotificationsReadUseCase markAllNotificationsReadUseCase,
  })  : _getNotificationsUseCase = getNotificationsUseCase,
        _markNotificationReadUseCase = markNotificationReadUseCase,
        _markAllNotificationsReadUseCase = markAllNotificationsReadUseCase,
        super(const NotificationsState()) {
    on<FetchNotificationsEvent>(_fetch);
    on<LoadMoreNotificationsEvent>(_loadMore);
    on<MarkNotificationReadEvent>(_markRead);
    on<MarkAllNotificationsReadEvent>(_markAllRead);
  }

  final GetNotificationsUseCase _getNotificationsUseCase;
  final MarkNotificationReadUseCase _markNotificationReadUseCase;
  final MarkAllNotificationsReadUseCase _markAllNotificationsReadUseCase;

  Future<void> _fetch(
    FetchNotificationsEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    emit(
      state.copyWith(
        status: event.isRefresh ? state.status : Statuses.loading,
        category: event.category,
        limit: event.limit ?? state.limit,
        tz: event.tz ?? state.tz,
      ),
    );

    final result = await _getNotificationsUseCase(
      NotificationsQueryModel(
        category: event.category,
        limit: event.limit ?? state.limit,
        tz: event.tz ?? state.tz,
      ),
    );

    result.fold(
      onFailure: (failure) => emit(
        state.copyWith(
          error: failure,
          status: Statuses.error,
        ),
      ),
      onSuccess: (page) => emit(
        state.copyWith(
          page: page,
          status: Statuses.success,
          error: null,
        ),
      ),
    );
  }

  Future<void> _loadMore(
    LoadMoreNotificationsEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    final cursor = state.page?.nextCursor;

    if (state.isLoadingMore || !state.hasMore || cursor == null) return;

    emit(state.copyWith(isLoadingMore: true));

    final result = await _getNotificationsUseCase(
      NotificationsQueryModel(
        category: state.category,
        cursor: cursor,
        limit: state.limit,
        tz: state.tz,
      ),
    );

    result.fold(
      onFailure: (failure) => emit(
        state.copyWith(
          isLoadingMore: false,
          error: failure,
        ),
      ),
      onSuccess: (page) => emit(
        state.copyWith(
          isLoadingMore: false,
          page: page.copyWith(
            groups: _mergeGroups(state.groups, page.groups),
          ),
        ),
      ),
    );
  }

  Future<void> _markRead(
    MarkNotificationReadEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    final result = await _markNotificationReadUseCase(
      NotificationId(id: event.id),
    );

    result.fold(
      onFailure: (failure) => emit(state.copyWith(error: failure)),
      onSuccess: (marked) {
        final page = state.page;

        if (page == null) return;

        emit(
          state.copyWith(
            page: page.copyWith(
              unreadCount: marked.unreadCount,
              groups: _updateItems(
                page.groups,
                (item) => item.id == marked.id
                    ? item.copyWith(isRead: marked.isRead)
                    : item,
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _markAllRead(
    MarkAllNotificationsReadEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    final result = await _markAllNotificationsReadUseCase(
      MarkAllReadParams(category: event.category),
    );

    result.fold(
      onFailure: (failure) => emit(state.copyWith(error: failure)),
      onSuccess: (marked) {
        final page = state.page;

        if (page == null) return;

        emit(
          state.copyWith(
            page: page.copyWith(
              unreadCount: marked.unreadCount,
              groups: _updateItems(
                page.groups,
                (item) => event.category == null || item.category == event.category
                    ? item.copyWith(isRead: true)
                    : item,
              ),
            ),
          ),
        );
      },
    );
  }

  /// Курсорная пагинация может вернуть ту же группу (`today`, `earlier`),
  /// что уже есть на экране — тогда дописываем в неё items, а не дублируем
  /// заголовок группы.
  List<NotificationGroupModel> _mergeGroups(
    List<NotificationGroupModel> current,
    List<NotificationGroupModel> incoming,
  ) {
    final merged = [...current];

    for (final group in incoming) {
      final index = merged.indexWhere((e) => e.key == group.key);

      if (index == -1) {
        merged.add(group);
        continue;
      }

      merged[index] = merged[index].copyWith(
        items: [
          ...merged[index].items,
          ...group.items,
        ],
      );
    }

    return merged;
  }

  List<NotificationGroupModel> _updateItems(
    List<NotificationGroupModel> groups,
    NotificationModel Function(NotificationModel item) update,
  ) {
    return groups
        .map(
          (group) => group.copyWith(
            items: group.items.map(update).toList(),
          ),
        )
        .toList();
  }
}
