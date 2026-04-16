// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'popup_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PopupModel _$PopupModelFromJson(Map<String, dynamic> json) => PopupModel(
  id: (json['id'] as num?)?.toInt(),
  title: json['title'] as String?,
  body: json['body'] as String?,
  buttonText: json['buttonText'] as String?,
  targetPage: json['targetPage'] as String?,
  imageUrl: json['imageUrl'] as String?,
  type: $enumDecodeNullable(_$NotificationTypeEnumMap, json['type']),
  data: json['data'] == null
      ? null
      : NotificationPaylodModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PopupModelToJson(PopupModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'buttonText': instance.buttonText,
      'targetPage': instance.targetPage,
      'imageUrl': instance.imageUrl,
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
