import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:notification/notification.dart';

class PushNotificationService {
  PushNotificationService(
      {required PushNotificationRemoteDataSource remoteDataSource,
      required PushNotificationLocalDataSource localDataSource})
      : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;
  final _firebaseMessaging = FirebaseMessaging.instance;
  final _localNotifications = FlutterLocalNotificationsPlugin();
  final PushNotificationRemoteDataSource _remoteDataSource;
  final PushNotificationLocalDataSource _localDataSource;

  Future<void> initNotification() async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final notification = message.notification;
      if (notification != null) {
        if (notification.android != null) {
          _showNotificationAndroid(notification);
        } else if (notification.apple != null) {
          _showNotificationIOS(notification);
        }
      }
    });
  }

  Future<void> requestNotificationPermission() async {
    final permission = await _firebaseMessaging.requestPermission();
    if (permission.authorizationStatus == AuthorizationStatus.authorized) {
      await _firebaseMessaging.setAutoInitEnabled(true);
      handleTokenRegistration();
      initNotification();
    }
  }

  Future<void> handleTokenRegistration() async {
    final token = await _getDeviceToken();
    if (token != null) {
      final savedToken = _localDataSource.getPushNotificationToken();
      if (savedToken != token || savedToken == null) {
        _sendPushNotification(
          PushNotificationRequestDto(
            token: token,
            platform: Platform.isAndroid ? "android" : "ios",
          ),
        );
        await _localDataSource.savePushNotificationToken(
          token,
        );
      }
    }
  }

  Future<String?> _getDeviceToken() async {
    return _firebaseMessaging.getToken();
  }

  Future<void> _sendPushNotification(PushNotificationRequestDto request) async {
    await _remoteDataSource.pushNotification(request);
  }

  Future<void> _showNotificationAndroid(RemoteNotification notification) async {
    const android = AndroidNotificationDetails(
      'default_channel',
      'General',
      importance: Importance.max,
      priority: Priority.high,
    );
    const details = NotificationDetails(android: android);
    await _localNotifications.show(
      0,
      notification.title,
      notification.body,
      details,
    );
  }

  Future<void> _showNotificationIOS(RemoteNotification notification) async {
    const ios = DarwinNotificationDetails();
    const details = NotificationDetails(iOS: ios);
    await _localNotifications.show(
      0,
      notification.title,
      notification.body,
      details,
    );
  }
}
