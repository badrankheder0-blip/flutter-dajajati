// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_rate_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiRateParams _$AiRateParamsFromJson(Map<String, dynamic> json) => AiRateParams(
  rating: (json['rating'] as num?)?.toInt(),
  comment: json['comment'] as String?,
);

Map<String, dynamic> _$AiRateParamsToJson(AiRateParams instance) =>
    <String, dynamic>{'rating': ?instance.rating, 'comment': ?instance.comment};
