// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_item_to_cart_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddItemToCartParams _$AddItemToCartParamsFromJson(Map<String, dynamic> json) =>
    AddItemToCartParams(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => CartItemParams.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AddItemToCartParamsToJson(
  AddItemToCartParams instance,
) => <String, dynamic>{'items': instance.items};

CartItemParams _$CartItemParamsFromJson(Map<String, dynamic> json) =>
    CartItemParams(
      productId: (json['productId'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toInt(),
      offerContext: json['offerContext'] == null
          ? null
          : OfferContextParams.fromJson(
              json['offerContext'] as Map<String, dynamic>,
            ),
      selectedOptions: (json['selectedOptions'] as List<dynamic>?)
          ?.map((e) => SelectedOptionParams.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CartItemParamsToJson(CartItemParams instance) =>
    <String, dynamic>{
      'productId': ?instance.productId,
      'quantity': ?instance.quantity,
      'offerContext': ?instance.offerContext,
      'selectedOptions': ?instance.selectedOptions,
    };

OfferContextParams _$OfferContextParamsFromJson(Map<String, dynamic> json) =>
    OfferContextParams(offerId: (json['offerId'] as num?)?.toInt());

Map<String, dynamic> _$OfferContextParamsToJson(OfferContextParams instance) =>
    <String, dynamic>{'offerId': ?instance.offerId};

SelectedOptionParams _$SelectedOptionParamsFromJson(
  Map<String, dynamic> json,
) => SelectedOptionParams(
  optionId: (json['optionId'] as num?)?.toInt(),
  choiceIds: (json['choiceIds'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$SelectedOptionParamsToJson(
  SelectedOptionParams instance,
) => <String, dynamic>{
  'optionId': ?instance.optionId,
  'choiceIds': ?instance.choiceIds,
};
