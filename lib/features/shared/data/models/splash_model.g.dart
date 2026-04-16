// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'splash_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SplashModel _$SplashModelFromJson(Map<String, dynamic> json) => SplashModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  mediaUrl: json['mediaUrl'] as String?,
  mediaType: json['mediaType'] as String?,
  link: json['link'] as String?,
  order: (json['order'] as num?)?.toInt(),
);

Map<String, dynamic> _$SplashModelToJson(SplashModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'mediaUrl': instance.mediaUrl,
      'mediaType': instance.mediaType,
      'link': instance.link,
      'order': instance.order,
    };
