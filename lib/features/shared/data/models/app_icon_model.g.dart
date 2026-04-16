// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_icon_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppIconModel _$AppIconModelFromJson(Map<String, dynamic> json) => AppIconModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  iconUrl: json['iconUrl'] as String?,
);

Map<String, dynamic> _$AppIconModelToJson(AppIconModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'iconUrl': instance.iconUrl,
    };
