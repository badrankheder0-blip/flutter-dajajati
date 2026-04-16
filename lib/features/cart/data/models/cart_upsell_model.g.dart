// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_upsell_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartUpsellModel _$CartUpsellModelFromJson(Map<String, dynamic> json) =>
    CartUpsellModel(
      id: (json['id'] as num?)?.toInt(),
      productId: (json['productId'] as num?)?.toInt(),
      product: json['product'] == null
          ? null
          : ProductModel.fromJson(json['product'] as Map<String, dynamic>),
      description: json['description'] as String?,
      introductoryText: json['introductoryText'] as String?,
      priority: (json['priority'] as num?)?.toInt(),
      virtualQuantity: (json['virtualQuantity'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CartUpsellModelToJson(CartUpsellModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'product': instance.product,
      'description': instance.description,
      'introductoryText': instance.introductoryText,
      'priority': instance.priority,
      'virtualQuantity': instance.virtualQuantity,
    };
