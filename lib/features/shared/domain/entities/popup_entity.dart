import 'package:dajajati/features/notifications/data/enum/notification_type.dart';
import 'package:dajajati/features/notifications/domain/entities/notification_entity.dart';

class PopupEntity {
  final int id;
  final String title;
  final String body;
  final String buttonText;
  final String targetPage;
  final String imageUrl;
  final NotificationType type;
  final NotificationPaylodEntity data;

  PopupEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.buttonText,
    required this.targetPage,
    required this.imageUrl,
    required this.type,
    required this.data,
  });
}
