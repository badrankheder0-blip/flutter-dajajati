import 'dart:convert';

import 'package:dajajati/features/notifications/data/enum/notification_type.dart';
import 'package:dajajati/features/orders/data/enum/order_status.dart';
import 'package:json_annotation/json_annotation.dart';

import 'notification_model.dart';

part 'firebase_notification_model.g.dart';

@JsonSerializable()
class FirebaseNotificationModel {
  final String? notificationId;
  final String? notificationType;
  @JsonKey(fromJson: NotificationModel.typeFromJson)
  final NotificationType? type;
  @JsonKey(fromJson: handleData)
  final FirebaseNotificationDataModel? data;

  static FirebaseNotificationDataModel? handleData(dynamic value) {
    if (value == null) return null;

    if (value is String) {
      return FirebaseNotificationDataModel.fromJson(
        jsonDecode(value) as Map<String, dynamic>,
      );
    }

    if (value is Map<String, dynamic>) {
      return FirebaseNotificationDataModel.fromJson(value);
    }

    return null;
  }

  FirebaseNotificationModel({
    this.notificationId,
    this.notificationType,
    this.type,
    this.data,
  });

  factory FirebaseNotificationModel.fromJson(Map<String, dynamic> json) =>
      _$FirebaseNotificationModelFromJson(json);

  Map<String, dynamic> toJson() => _$FirebaseNotificationModelToJson(this);
}

@JsonSerializable()
class FirebaseNotificationDataModel {
  @JsonKey(fromJson: handleId)
  final int? id;
  final OrderStatus? status;
  final String? name;

  static int? handleId(dynamic value) {
    if (value == null) return null;
    if (value is String) {
      return num.parse(value).toInt();
    }
    if (value is int) {
      return value;
    }
    return null;
  }

  FirebaseNotificationDataModel({this.id, this.status, this.name});

  factory FirebaseNotificationDataModel.fromJson(Map<String, dynamic> json) =>
      _$FirebaseNotificationDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$FirebaseNotificationDataModelToJson(this);
}
