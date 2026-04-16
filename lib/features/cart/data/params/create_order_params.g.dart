// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_order_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateOrderParams _$CreateOrderParamsFromJson(Map<String, dynamic> json) =>
    CreateOrderParams(
      userId: json['userId'] as String,
      cartId: json['cartId'] as String,
      couponId: (json['couponId'] as num?)?.toInt(),
      discount: (json['discount'] as num?)?.toInt(),
      branchId: (json['branchId'] as num?)?.toInt(),
      addressId: (json['addressId'] as num?)?.toInt(),
      isPickup: json['isPickup'] as bool,
      pickupTime: json['pickupTime'] as String?,
    );

Map<String, dynamic> _$CreateOrderParamsToJson(CreateOrderParams instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'cartId': instance.cartId,
      'couponId': ?instance.couponId,
      'discount': ?instance.discount,
      'branchId': ?instance.branchId,
      'addressId': ?instance.addressId,
      'isPickup': instance.isPickup,
      'pickupTime': ?instance.pickupTime,
    };

CreateOrderItemsParams _$CreateOrderItemsParamsFromJson(
  Map<String, dynamic> json,
) => CreateOrderItemsParams(
  productId: (json['productId'] as num).toInt(),
  quantity: (json['quantity'] as num).toInt(),
  selectedOptions: (json['selectedOptions'] as List<dynamic>)
      .map(
        (e) => CreateOrderSelectedOptionsParams.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList(),
);

Map<String, dynamic> _$CreateOrderItemsParamsToJson(
  CreateOrderItemsParams instance,
) => <String, dynamic>{
  'productId': instance.productId,
  'quantity': instance.quantity,
  'selectedOptions': instance.selectedOptions,
};

CreateOrderSelectedOptionsParams _$CreateOrderSelectedOptionsParamsFromJson(
  Map<String, dynamic> json,
) => CreateOrderSelectedOptionsParams(
  optionId: (json['optionId'] as num).toInt(),
  choiceIds: (json['choiceIds'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$CreateOrderSelectedOptionsParamsToJson(
  CreateOrderSelectedOptionsParams instance,
) => <String, dynamic>{
  'optionId': instance.optionId,
  'choiceIds': instance.choiceIds,
};
