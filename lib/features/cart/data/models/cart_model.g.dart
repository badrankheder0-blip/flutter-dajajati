// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartModel _$CartModelFromJson(Map<String, dynamic> json) => CartModel(
  cartId: json['cartId'] as String?,
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => CartItemModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  totals: json['totals'] == null
      ? null
      : CartTotalsModel.fromJson(json['totals'] as Map<String, dynamic>),
  appliedOffers: (json['appliedOffers'] as List<dynamic>?)
      ?.map((e) => CartAppliedOfferModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CartModelToJson(CartModel instance) => <String, dynamic>{
  'cartId': instance.cartId,
  'items': instance.items,
  'totals': instance.totals,
  'appliedOffers': instance.appliedOffers,
};

CartItemModel _$CartItemModelFromJson(Map<String, dynamic> json) =>
    CartItemModel(
      id: (json['id'] as num?)?.toInt(),
      productId: (json['productId'] as num?)?.toInt(),
      productName: json['productName'] as String?,
      quantity: (json['quantity'] as num?)?.toInt(),
      originalUnitPrice: json['originalUnitPrice'] as String?,
      finalUnitPrice: json['finalUnitPrice'] as String?,
      offerId: (json['offerId'] as num?)?.toInt(),
      meta: json['meta'] == null
          ? null
          : CartItemMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
      lineTotal: json['lineTotal'] as String?,
      lineDiscount: json['lineDiscount'] as String?,
      productImage: json['productImage'] as String?,
    );

Map<String, dynamic> _$CartItemModelToJson(CartItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'productName': instance.productName,
      'productImage': instance.productImage,
      'quantity': instance.quantity,
      'originalUnitPrice': instance.originalUnitPrice,
      'finalUnitPrice': instance.finalUnitPrice,
      'offerId': instance.offerId,
      'meta': instance.meta,
      'lineTotal': instance.lineTotal,
      'lineDiscount': instance.lineDiscount,
    };

CartItemMetaModel _$CartItemMetaModelFromJson(Map<String, dynamic> json) =>
    CartItemMetaModel(
      isFree: json['isFree'] as bool?,
      freeQuantity: (json['freeQuantity'] as num?)?.toInt(),
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$CartItemMetaModelToJson(CartItemMetaModel instance) =>
    <String, dynamic>{
      'isFree': instance.isFree,
      'freeQuantity': instance.freeQuantity,
      'reason': instance.reason,
    };

CartTotalsModel _$CartTotalsModelFromJson(Map<String, dynamic> json) =>
    CartTotalsModel(
      subtotalOriginal: json['subtotalOriginal'] as String?,
      subtotalFinal: json['subtotalFinal'] as String?,
      discountTotal: json['discountTotal'] as String?,
      deliveryFee: json['deliveryFee'] as String?,
      total: json['total'] as String?,
    );

Map<String, dynamic> _$CartTotalsModelToJson(CartTotalsModel instance) =>
    <String, dynamic>{
      'subtotalOriginal': instance.subtotalOriginal,
      'subtotalFinal': instance.subtotalFinal,
      'discountTotal': instance.discountTotal,
      'deliveryFee': instance.deliveryFee,
      'total': instance.total,
    };

CartAppliedOfferModel _$CartAppliedOfferModelFromJson(
  Map<String, dynamic> json,
) => CartAppliedOfferModel(
  offerId: (json['offerId'] as num?)?.toInt(),
  offerName: json['offerName'] as String?,
  type: $enumDecodeNullable(_$OfferTypeEnumMap, json['type']),
  discountAmount: json['discountAmount'] as String?,
);

Map<String, dynamic> _$CartAppliedOfferModelToJson(
  CartAppliedOfferModel instance,
) => <String, dynamic>{
  'offerId': instance.offerId,
  'offerName': instance.offerName,
  'type': _$OfferTypeEnumMap[instance.type],
  'discountAmount': instance.discountAmount,
};

const _$OfferTypeEnumMap = {
  OfferType.buyXGetY: 'BUY_X_GET_Y',
  OfferType.bundle: 'BUNDLE',
  OfferType.orderDiscount: 'ORDER_DISCOUNT',
  OfferType.freeDelivery: 'FREE_DELIVERY',
  OfferType.firstOrder: 'FIRST_ORDER',
  OfferType.userBirthday: 'USER_BIRTHDAY',
  OfferType.dajajtiBirthday: 'DAJAJTI_BIRTHDAY',
  OfferType.happyHour: 'HAPPY_HOUR',
  OfferType.referralReward: 'REFERRAL_REWARD',
  OfferType.vipCustomer: 'CUSTOMER_VIP',
};
