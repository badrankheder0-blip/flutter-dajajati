import 'package:dajajati/features/notifications/data/enum/notification_type.dart';
import 'package:dajajati/features/notifications/domain/entities/notification_entity.dart';

class SliderEntity {
  final int id;
  final String title;
  final String subtitle;
  final String mediaUrl;
  final String link;
  final int order;
  final NotificationType type;
  final NotificationPaylodEntity data;

  SliderEntity({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.mediaUrl,
    required this.link,
    required this.order,
    required this.type,
    required this.data,
  });
}
