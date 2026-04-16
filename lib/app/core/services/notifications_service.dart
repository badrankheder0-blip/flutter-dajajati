import 'dart:convert';
import 'dart:developer';
import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/features/notifications/data/mapper/notification_mapper.dart';
import 'package:dajajati/features/notifications/data/models/firebase_notification_model.dart';
import 'package:dajajati/features/notifications/data/models/notification_model.dart';
import 'package:dajajati/features/notifications/domain/repository/notification_repository.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

class NotificationsService {
  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> initNotificationService() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@drawable/ic_notification');
    const DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings(
          defaultPresentSound: true,
          requestSoundPermission: true,
          requestBadgePermission: true,
          requestAlertPermission: true,
        );
    const DarwinInitializationSettings initializationSettingsMacOS =
        DarwinInitializationSettings(
          defaultPresentSound: true,
          requestSoundPermission: true,
          requestBadgePermission: true,
          requestAlertPermission: true,
        );

    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsDarwin,
          macOS: initializationSettingsMacOS,
        );

    await flutterLocalNotificationsPlugin.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: (details) {
        handleNotificationTap(details.payload);
      },
    );

    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();

    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(sound: true, badge: true, alert: true);

    FirebaseMessaging.onMessage.listen((message) {
      showNotification(message);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      handleNotificationTap(jsonEncode(message.data));
    });

    FirebaseMessaging.onBackgroundMessage(firebaseBackgroundHandler);
  }

  static Future<void> cancelAllNotification() async {
    await flutterLocalNotificationsPlugin.cancelAll();
  }

  static Future<void> showNotification(RemoteMessage message) async {
    if (message.notification?.title == null &&
        message.notification?.body == null) {
      return;
    }
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
          'general',
          'General Notification',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          icon: '@mipmap/ic_launcher',
        );

    const DarwinNotificationDetails iosPlatformChannelSpecifics =
        DarwinNotificationDetails(
          presentSound: true,
          presentAlert: true,
          threadIdentifier: 'general',
          subtitle: 'General Notification',
        );

    const DarwinNotificationDetails macosPlatformChannelSpecifics =
        DarwinNotificationDetails(
          presentSound: true,
          presentAlert: true,
          threadIdentifier: 'general',
          subtitle: 'General Notification',
        );

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iosPlatformChannelSpecifics,
      macOS: macosPlatformChannelSpecifics,
    );

    await flutterLocalNotificationsPlugin.show(
      id: DateTime.now().second,
      title: message.notification?.title ?? '',
      body: message.notification?.body ?? '',
      payload: jsonEncode(message.data),
      notificationDetails: platformChannelSpecifics,
    );
  }

  static Future<void> updateUserToken() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token != null) {
        final notificationRepo = Get.find<NotificationRepository>();
        await notificationRepo.updateFcmToken(token: token);
      }
      log('Token: \n${token.toString()}', name: 'Notification Service');
    } catch (e, stackTrace) {
      log(e.toString(), name: 'Notification Service');
      log(stackTrace.toString(), name: 'Notification Service');
    }
  }

  static Future<void> onMessageOpenApp() async {
    final details = await flutterLocalNotificationsPlugin
        .getNotificationAppLaunchDetails();

    if (details?.didNotificationLaunchApp ?? false) {
      // App was launched by tapping a local notification
      handleNotificationTap(details!.notificationResponse?.payload);
    }

    final messageInstance = FirebaseMessaging.instance;

    RemoteMessage? initialMessage = await messageInstance.getInitialMessage();

    if (initialMessage != null) {
      handleNotificationTap(jsonEncode(initialMessage.data));
    }
  }
}

@pragma('vm:entry-point')
Future<void> firebaseBackgroundHandler(RemoteMessage message) async {}

@pragma('vm:entry-point')
void handleNotificationTap(String? payload) async {
  if (payload != null) {
    final data = jsonDecode(payload);
    final notificationModel = FirebaseNotificationModel.fromJson(data);
    final notification = notificationModel.toDomain();
    onTapNotificationPayload(
      type: notification.type,
      payload: NotificationPaylodModel(
        id: notification.data.id,
        name: notification.data.name,
        status: notification.data.status,
      ).toDomain(),
    );
  }
}
