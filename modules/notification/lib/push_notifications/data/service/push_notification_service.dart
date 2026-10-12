import 'dart:io';
import 'dart:math' as math;
import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:notification/notification.dart';

/// Top-level function to handle background messages
/// This must be a top-level function (not a class method) because it runs in a separate isolate
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint(message.toString());
}

@pragma('vm:entry-point')
void onReceiveBackgroundNotification(NotificationResponse response) {
  try {
    if (response.payload != null && response.payload!.isNotEmpty) {
      final data = json.decode(response.payload!);
      debugPrint('Notification tapped: $data');
      // TODO: Add navigation logic here based on notification data
    }
  } catch (e) {
    debugPrint('Error handling notification response: $e');
  }
}

class PushNotificationService {
  PushNotificationService({
    required PushNotificationRemoteDataSource remoteDataSource,
    required PushNotificationLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  /// Android channel for DAISY pushes. Other local notification channels (geofence demo) must differ.
  static const channelId = 'daisy_push';

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  final PushNotificationRemoteDataSource _remoteDataSource;
  final PushNotificationLocalDataSource _localDataSource;

  // ================= INIT =================

  Future<void> init() async {
    await _requestPermission();
    await _setupLocalNotifications();
    await _registerToken();
    await _listenForeground();

    // Register background message handler
    FirebaseMessaging.onBackgroundMessage(
      firebaseMessagingBackgroundHandler,
    );

    // Handle notification taps when app was terminated
    final initialMessage = await _firebaseMessaging.getInitialMessage();
    if (initialMessage != null) {
      _handleNotificationTap(initialMessage);
    }

    // Handle notification taps when app is in background
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationTap);
  }

  void _handleNotificationTap(RemoteMessage message) {
    debugPrint('Notification tapped: ${message.data}');
    // TODO: Add navigation logic here based on notification data
  }

  Future<void> _requestPermission() async {
    final permission = await _firebaseMessaging.requestPermission();
    if (permission.authorizationStatus != AuthorizationStatus.authorized) {
      debugPrint('Push permission not granted');
    }
  }

  // ================= TOKEN =================

  Future<void> _registerToken() async {
    final token = await _firebaseMessaging.getToken();
    if (token == null) return;

    debugPrint('FCM Token: $token');

    final savedToken = _localDataSource.getPushNotificationToken();
    if (savedToken == token) return;

    await _remoteDataSource.pushNotification(
      PushNotificationRequestDto(
        token: token,
        platform: Platform.isAndroid ? 'android' : 'ios',
      ),
    );

    await _localDataSource.savePushNotificationToken(token);
  }

  // ================= LOCAL NOTIFICATION =================

  Future<void> _setupLocalNotifications() async {
    const androidChannel = AndroidNotificationChannel(
      channelId,
      'Default',
      description: 'Main notification channel',
      importance: Importance.high,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(androidChannel);

    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
    const androidSettings = AndroidInitializationSettings('ic_notification');

    const iosSettings = DarwinInitializationSettings();

    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      settings: settings,
      onDidReceiveBackgroundNotificationResponse: onReceiveBackgroundNotification,
      onDidReceiveNotificationResponse: onReceiveBackgroundNotification,
    );
  }

  Future<void> _listenForeground() async {
    FirebaseMessaging.onMessageOpenedApp.listen(
      (v) => _handleMessage(v.data),
    );
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('Foreground message received: ${message.messageId}');
      _showLocalNotification(message);
    });
  }

  void _handleMessage(
    Map<String, dynamic> data,
  ) {
    debugPrint(data.toString());
  }

  // ================= SHOW =================

  Future<void> _showLocalNotification(RemoteMessage message) async {
    int id = _getId(message.data['id']);
    const android = AndroidNotificationDetails(
      channelId,
      'Default',
      channelDescription: 'Default',
      importance: Importance.max,
      priority: Priority.high,
    );

    const ios = DarwinNotificationDetails();
    final title = message.notification?.title ?? message.data['title'] ?? '';
    final body = message.notification?.body ?? message.data['body'] ?? '';

    const details = NotificationDetails(
      android: android,
      iOS: ios,
    );

    await _localNotifications.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: details,
      payload: json.encode(message.data),
    );
  }

  int _getId(String? notificationId) {
    int id = 0;
    switch (notificationId) {
      case _?:
        id = int.parse(notificationId);
      default:
        id = math.Random.secure().nextInt(10);
    }
    return id;
  }
}
