// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'validate_cart_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ValidateCartParams _$ValidateCartParamsFromJson(Map<String, dynamic> json) =>
    ValidateCartParams(
      productIds: (json['productIds'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$ValidateCartParamsToJson(ValidateCartParams instance) =>
    <String, dynamic>{'productIds': instance.productIds};
