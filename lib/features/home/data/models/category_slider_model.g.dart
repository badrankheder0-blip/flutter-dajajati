// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_slider_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategorySliderModel _$CategorySliderModelFromJson(Map<String, dynamic> json) =>
    CategorySliderModel(
      id: (json['id'] as num?)?.toInt(),
      order: (json['order'] as num?)?.toInt(),
      media: json['media'] == null
          ? null
          : MediaModel.fromJson(json['media'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CategorySliderModelToJson(
  CategorySliderModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'order': instance.order,
  'media': instance.media,
};

MediaModel _$MediaModelFromJson(Map<String, dynamic> json) => MediaModel(
  url: json['url'] as String?,
  usage: json['usage'] as String?,
  key: json['key'] as String?,
);

Map<String, dynamic> _$MediaModelToJson(MediaModel instance) =>
    <String, dynamic>{
      'url': instance.url,
      'usage': instance.usage,
      'key': instance.key,
    };
