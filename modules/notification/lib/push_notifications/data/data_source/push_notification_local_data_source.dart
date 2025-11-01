import 'package:common_base/common_base.dart';

class PushNotificationLocalDataSource {
  const PushNotificationLocalDataSource({
    required LocalStorage localStorage,
  }) : _localStorage = localStorage;
  final LocalStorage _localStorage;


  Future<void> savePushNotificationToken(String fcmToken) async {
    await _localStorage.setString(
      LocalStorageKey.fcmToken,
      fcmToken,
    );
  }

  String? getPushNotificationToken() {
    return _localStorage.getString(
      LocalStorageKey.fcmToken,
    );
  }
}
