// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rate_order_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RateOrderParams _$RateOrderParamsFromJson(Map<String, dynamic> json) =>
    RateOrderParams(
      mealRating: (json['mealRating'] as num?)?.toInt(),
      deliveryRating: (json['deliveryRating'] as num?)?.toInt(),
      comment: json['comment'] as String?,
    );

Map<String, dynamic> _$RateOrderParamsToJson(RateOrderParams instance) =>
    <String, dynamic>{
      'mealRating': ?instance.mealRating,
      'deliveryRating': ?instance.deliveryRating,
      'comment': ?instance.comment,
    };
