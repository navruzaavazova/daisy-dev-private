import 'package:network/network.dart';
import 'package:notification/notification.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  const NotificationsRepositoryImpl({
    required NotificationsRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final NotificationsRemoteDataSource _remoteDataSource;

  @override
  Future<NotificationsPageModel> getNotifications(
    NotificationsQueryModel query,
  ) async {
    final result = await _remoteDataSource.getNotifications(
      NotificationsQueryRequestDto(
        category: query.category?.queryValue,
        cursor: query.cursor,
        limit: query.limit,
        tz: query.tz,
      ),
    );

    final data = result.data;

    if (data == null) {
      throw const ParseFailure(message: 'No notifications data');
    }

    return data.toEntity();
  }

  @override
  Future<MarkReadResultModel> markAsRead({required NotificationId id}) async {
    final result = await _remoteDataSource.markAsRead(
      notificationId: id.id,
    );

    final data = result.data;

    if (data == null) {
      throw const ParseFailure(message: 'No notification read data');
    }

    return data.toEntity();
  }

  @override
  Future<MarkAllReadResultModel> markAllAsRead(
    MarkAllReadParams params,
  ) async {
    final result = await _remoteDataSource.markAllAsRead(
      MarkAllReadRequestDto(
        category: params.category?.queryValue,
      ),
    );

    final data = result.data;

    if (data == null) {
      throw const ParseFailure(message: 'No notifications read-all data');
    }

    return data.toEntity();
  }

  @override
  Future<int> getUnreadCount() async {
    final result = await _remoteDataSource.getUnreadCount();

    final data = result.data;

    if (data == null) {
      throw const ParseFailure(message: 'No unread count data');
    }

    return data.unreadCount;
  }
}
