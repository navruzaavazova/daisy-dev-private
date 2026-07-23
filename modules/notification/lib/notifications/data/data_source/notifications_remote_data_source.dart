import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';

class NotificationsRemoteDataSource {
  const NotificationsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<NotificationsResponse> getNotifications(
    NotificationsQueryRequestDto query,
  ) async {
    return _apiService.get(
      Endpoints.notifications,
      params: query.toJson(),
      parser: ObjectParser(
        NotificationsResponse.fromJson,
      ),
    );
  }

  Future<MarkReadResponse> markAsRead({required String notificationId}) async {
    return _apiService.post(
      Endpoints.notificationRead(notificationId),
      parser: ObjectParser(
        MarkReadResponse.fromJson,
      ),
    );
  }

  Future<MarkAllReadResponse> markAllAsRead(
    MarkAllReadRequestDto request,
  ) async {
    return _apiService.post(
      Endpoints.notificationsReadAll,
      body: request.toJson(),
      parser: ObjectParser(
        MarkAllReadResponse.fromJson,
      ),
    );
  }

  Future<UnreadCountResponse> getUnreadCount() async {
    return _apiService.get(
      Endpoints.notificationsUnreadCount,
      parser: ObjectParser(
        UnreadCountResponse.fromJson,
      ),
    );
  }
}
