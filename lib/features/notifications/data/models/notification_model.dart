import 'package:dajajati/features/notifications/data/enum/notification_type.dart';
import 'package:dajajati/features/orders/data/enum/order_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notification_model.g.dart';

@JsonSerializable()
class NotificationModel {
  final int? id;
  final String? userId;
  final String? title;
  final String? message;
  final bool? read;
  final String? createdAt;
  @JsonKey(fromJson: typeFromJson)
  final NotificationType? payloadType;
  final NotificationPaylodModel? payload;

  NotificationModel({
    this.id,
    this.userId,
    this.title,
    this.message,
    this.read,
    this.createdAt,
    this.payloadType,
    this.payload,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationModelToJson(this);

  static NotificationType? typeFromJson(dynamic value) {
    if (value == null) return null;

    final type = value.toString().toLowerCase();

    switch (type) {
      case 'product':
        return NotificationType.product;
      case 'order':
        return NotificationType.order;
      case 'offer':
        return NotificationType.offer;
      case 'app_icon':
      case 'appicon':
        return NotificationType.appIcon;
      default:
        return NotificationType.other;
    }
  }
}

@JsonSerializable()
class NotificationPaylodModel {
  final int? id;
  final OrderStatus? status;
  final String? name;

  NotificationPaylodModel({this.id, this.status, this.name});

  factory NotificationPaylodModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationPaylodModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationPaylodModelToJson(this);
}
