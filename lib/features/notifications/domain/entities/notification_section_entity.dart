import 'package:dajajati/features/notifications/domain/entities/notification_entity.dart';

class NotificationSectionEntity {
  final DateTime date;
  final List<NotificationEntity> data;

  NotificationSectionEntity({required this.date, required this.data});
}
