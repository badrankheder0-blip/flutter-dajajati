// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationModel _$NotificationModelFromJson(Map<String, dynamic> json) =>
    NotificationModel(
      id: (json['id'] as num?)?.toInt(),
      userId: json['userId'] as String?,
      title: json['title'] as String?,
      message: json['message'] as String?,
      read: json['read'] as bool?,
      createdAt: json['createdAt'] as String?,
      payloadType: NotificationModel.typeFromJson(json['payloadType']),
      payload: json['payload'] == null
          ? null
          : NotificationPaylodModel.fromJson(
              json['payload'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$NotificationModelToJson(NotificationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'title': instance.title,
      'message': instance.message,
      'read': instance.read,
      'createdAt': instance.createdAt,
      'payloadType': _$NotificationTypeEnumMap[instance.payloadType],
      'payload': instance.payload,
    };

const _$NotificationTypeEnumMap = {
  NotificationType.product: 'product',
  NotificationType.order: 'order',
  NotificationType.offer: 'offer',
  NotificationType.appIcon: 'app_icon',
  NotificationType.other: 'other',
};

NotificationPaylodModel _$NotificationPaylodModelFromJson(
  Map<String, dynamic> json,
) => NotificationPaylodModel(
  id: (json['id'] as num?)?.toInt(),
  status: $enumDecodeNullable(_$OrderStatusEnumMap, json['status']),
  name: json['name'] as String?,
);

Map<String, dynamic> _$NotificationPaylodModelToJson(
  NotificationPaylodModel instance,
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
