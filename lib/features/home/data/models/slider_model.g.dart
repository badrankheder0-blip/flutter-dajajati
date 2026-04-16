// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slider_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SliderModel _$SliderModelFromJson(Map<String, dynamic> json) => SliderModel(
  id: (json['id'] as num?)?.toInt(),
  title: json['title'] as String?,
  subtitle: json['subtitle'] as String?,
  mediaUrl: json['mediaUrl'] as String?,
  link: json['link'] as String?,
  order: (json['order'] as num?)?.toInt(),
  type: $enumDecodeNullable(_$NotificationTypeEnumMap, json['type']),
  data: json['data'] == null
      ? null
      : NotificationPaylodModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SliderModelToJson(SliderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'mediaUrl': instance.mediaUrl,
      'link': instance.link,
      'order': instance.order,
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
