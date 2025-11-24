import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationHelper {
  static final FlutterLocalNotificationsPlugin notification =
      FlutterLocalNotificationsPlugin();

  // Inisialisasi notifikasi
  static Future<void> initialize() async {
    // Android settings
    const AndroidInitializationSettings android =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS settings
    const DarwinInitializationSettings ios = DarwinInitializationSettings();

    // Gabungkan settings
    const InitializationSettings initializationSettings =
        InitializationSettings(android: android, iOS: ios);

    await notification.initialize(initializationSettings);

    // Request permission
    if (Platform.isAndroid) {
      await notification
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();
    } else if (Platform.isIOS) {
      await notification
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions();
    }
  }

  // Menampilkan notifikasi
  static Future<void> show(RemoteMessage message) async {
    const AndroidNotificationDetails android = AndroidNotificationDetails(
      'channelId',
      'channelName',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );

    const DarwinNotificationDetails ios = DarwinNotificationDetails();

    const NotificationDetails notificationDetails =
        NotificationDetails(android: android, iOS: ios);

    await notification.show(
      message.hashCode,
      message.notification?.title,
      message.notification?.body,
      notificationDetails,
    );
  }
}
