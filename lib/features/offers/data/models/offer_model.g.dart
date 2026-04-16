// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OfferModel _$OfferModelFromJson(Map<String, dynamic> json) => OfferModel(
  id: (json['id'] as num?)?.toInt(),
  type: $enumDecodeNullable(_$OfferTypeEnumMap, json['type']),
  name: json['name'] as String?,
  description: json['description'] as String?,
  sliderImage: json['sliderImage'] as String?,
  startDate: json['startDate'] as String?,
  endDate: json['endDate'] as String?,
  notificationText: json['notificationText'] as String?,
  active: json['active'] as bool?,
  productIds: (json['productIds'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  categoryIds: (json['categoryIds'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  buyQuantity: (json['buyQuantity'] as num?)?.toInt(),
  getQuantity: (json['getQuantity'] as num?)?.toInt(),
  bundleProducts: (json['bundleProducts'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  startTime: json['startTime'] as String?,
  endTime: json['endTime'] as String?,
  daysOfWeek: (json['daysOfWeek'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  priceBefore: json['priceBefore'] as num?,
  priceAfter: json['priceAfter'] as num?,
);

Map<String, dynamic> _$OfferModelToJson(OfferModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$OfferTypeEnumMap[instance.type],
      'name': instance.name,
      'description': instance.description,
      'sliderImage': instance.sliderImage,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'notificationText': instance.notificationText,
      'active': instance.active,
      'productIds': instance.productIds,
      'categoryIds': instance.categoryIds,
      'buyQuantity': instance.buyQuantity,
      'getQuantity': instance.getQuantity,
      'bundleProducts': instance.bundleProducts,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'daysOfWeek': instance.daysOfWeek,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'priceBefore': instance.priceBefore,
      'priceAfter': instance.priceAfter,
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
