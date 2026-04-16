import 'package:dajajati/features/notifications/data/enum/notification_type.dart';
import 'package:dajajati/features/orders/data/enum/order_status.dart';

class FirebaseNotificationEntity {
  final String notificationId;
  final String notificationType;
  final NotificationType type;
  final FirebaseNotificationDataEntity data;

  FirebaseNotificationEntity({
    required this.notificationId,
    required this.notificationType,
    required this.type,
    required this.data,
  });
}

class FirebaseNotificationDataEntity {
  final int id;
  final OrderStatus status;
  final String name;

  FirebaseNotificationDataEntity({
    required this.id,
    required this.status,
    required this.name,
  });
}
