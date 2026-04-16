import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'notifications_service.dart';

class FirebaseService {
  FirebaseService._();

  static Future<void> initFirebaseService({
    bool withLocalNotification = true,
  }) async {
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      if (withLocalNotification) {
        await NotificationsService.initNotificationService();
      }
    } catch (e, stackTrace) {
      log(e.toString(), name: 'Firebase Service');
      log(stackTrace.toString(), name: 'Firebase Service');
    }
  }
}
