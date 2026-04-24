import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';

class PushNotificationRemoteDataSource {
  const PushNotificationRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<PushNotificationResponse> pushNotification(
      PushNotificationRequestDto request) async {
    return _apiService.post(
      Endpoints.pushNotification,
      body: request.toJson(),
      parser: ObjectParser(
        PushNotificationResponse.fromJson,
      ),
    );
  }
}
