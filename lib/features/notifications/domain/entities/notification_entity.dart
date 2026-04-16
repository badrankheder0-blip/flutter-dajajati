import 'package:dajajati/features/notifications/data/enum/notification_type.dart';
import 'package:dajajati/features/orders/data/enum/order_status.dart';

class NotificationEntity {
  final int id;
  final String userId;
  final String title;
  final String message;
  final bool read;
  final String createdAt;
  final NotificationType payloadType;
  final NotificationPaylodEntity payload;

  NotificationEntity({
    required this.id,
    required this.userId,
    required this.title,
    required this.message,
    required this.read,
    required this.createdAt,
    required this.payloadType,
    required this.payload,
  });

  NotificationEntity copyWith({
    int? id,
    String? userId,
    String? title,
    String? message,
    bool? read,
    String? createdAt,
    NotificationType? payloadType,
    NotificationPaylodEntity? payload,
  }) {
    return NotificationEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      message: message ?? this.message,
      read: read ?? this.read,
      createdAt: createdAt ?? this.createdAt,
      payloadType: payloadType ?? this.payloadType,
      payload: payload ?? this.payload,
    );
  }
}

class NotificationPaylodEntity {
  final int id;
  final OrderStatus status;
  final String name;

  NotificationPaylodEntity({
    required this.id,
    required this.status,
    required this.name,
  });
}
