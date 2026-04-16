// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firebase_notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FirebaseNotificationModel _$FirebaseNotificationModelFromJson(
  Map<String, dynamic> json,
) => FirebaseNotificationModel(
  notificationId: json['notificationId'] as String?,
  notificationType: json['notificationType'] as String?,
  type: NotificationModel.typeFromJson(json['type']),
  data: FirebaseNotificationModel.handleData(json['data']),
);

Map<String, dynamic> _$FirebaseNotificationModelToJson(
  FirebaseNotificationModel instance,
) => <String, dynamic>{
  'notificationId': instance.notificationId,
  'notificationType': instance.notificationType,
  'type': _$NotificationTypeEnumMap[instance.type],
  'data': instance.data,
};

const _$NotificationTypeEnumMap = {
  NotificationType.product: 'product',
  NotificationType.order: 'order',
  NotificationType.offer: 'offer',
  NotificationType.appIcon: 'app_icon',
  NotificationType.other: 'other',
};

FirebaseNotificationDataModel _$FirebaseNotificationDataModelFromJson(
  Map<String, dynamic> json,
) => FirebaseNotificationDataModel(
  id: FirebaseNotificationDataModel.handleId(json['id']),
  status: $enumDecodeNullable(_$OrderStatusEnumMap, json['status']),
  name: json['name'] as String?,
);

Map<String, dynamic> _$FirebaseNotificationDataModelToJson(
  FirebaseNotificationDataModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'status': _$OrderStatusEnumMap[instance.status],
  'name': instance.name,
};

const _$OrderStatusEnumMap = {
  OrderStatus.pendingFromCashier: 'PendingFromCashier',
  OrderStatus.pendingFromCustomerCare: 'PendingFromCustomerCare',
  OrderStatus.rejected: 'Rejected',
  OrderStatus.approved: 'Approved',
  OrderStatus.inKitchen: 'InKitchen',
  OrderStatus.outForDelivery: 'OutForDelivery',
  OrderStatus.delivered: 'Delivered',
  OrderStatus.readyToPickUp: 'ReadyToPickUp',
};
