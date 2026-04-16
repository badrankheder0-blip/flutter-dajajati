import 'package:dajajati/features/notifications/data/enum/notification_type.dart';
import 'package:dajajati/features/notifications/data/models/firebase_notification_model.dart';
import 'package:dajajati/features/notifications/data/models/notification_count_model.dart';
import 'package:dajajati/features/notifications/data/models/notification_model.dart';
import 'package:dajajati/features/notifications/domain/entities/firebase_notification_entity.dart';
import 'package:dajajati/features/notifications/domain/entities/notification_count_entity.dart';
import 'package:dajajati/features/notifications/domain/entities/notification_entity.dart';
import 'package:dajajati/features/orders/data/enum/order_status.dart';

extension NotificationMapper on NotificationModel? {
  NotificationEntity toDomain() {
    return NotificationEntity(
      id: this?.id ?? 0,
      userId: this?.userId ?? '',
      title: this?.title ?? '',
      message: this?.message ?? '',
      payloadType: this?.payloadType ?? NotificationType.other,
      read: this?.read ?? false,
      createdAt: this?.createdAt ?? '',
      payload:
          this?.payload?.toDomain() ?? NotificationPaylodModel().toDomain(),
    );
  }
}

extension NotificationDataMapper on NotificationPaylodModel? {
  NotificationPaylodEntity toDomain() {
    return NotificationPaylodEntity(
      id: this?.id ?? 0,
      status: this?.status ?? OrderStatus.pendingFromCustomerCare,
      name: this?.name ?? '',
    );
  }
}

extension NotificationCountMapper on NotificationCountModel? {
  NotificationCountEntity toDomain() {
    return NotificationCountEntity(count: this?.count ?? 0);
  }
}

extension FirebaseNotificationDataMapper on FirebaseNotificationDataModel? {
  FirebaseNotificationDataEntity toDomain() {
    return FirebaseNotificationDataEntity(
      id: this?.id ?? 0,
      status: this?.status ?? OrderStatus.rejected,
      name: this?.name ?? '',
    );
  }
}

extension FirebaseNotificationMapper on FirebaseNotificationModel? {
  FirebaseNotificationEntity toDomain() {
    return FirebaseNotificationEntity(
      notificationId: this?.notificationId ?? '',
      notificationType: this?.notificationType ?? '',
      type: this?.type ?? NotificationType.other,
      data:
          this?.data?.toDomain() ?? FirebaseNotificationDataModel().toDomain(),
    );
  }
}
