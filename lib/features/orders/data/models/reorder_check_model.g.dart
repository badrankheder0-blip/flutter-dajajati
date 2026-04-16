// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reorder_check_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReorderCheckModel _$ReorderCheckModelFromJson(Map<String, dynamic> json) =>
    ReorderCheckModel(
      unavailableItems: (json['unavailableItems'] as List<dynamic>?)
          ?.map(
            (e) => UnavailableItemsModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ReorderCheckModelToJson(ReorderCheckModel instance) =>
    <String, dynamic>{
      'unavailableItems': instance.unavailableItems,
      'message': instance.message,
    };

UnavailableItemsModel _$UnavailableItemsModelFromJson(
  Map<String, dynamic> json,
) => UnavailableItemsModel(
  id: (json['id'] as num?)?.toInt(),
  reason: $enumDecodeNullable(_$ReorderCheckReasonEnumMap, json['reason']),
  productName: json['productName'] as String?,
  productImageUrl: json['productImageUrl'] as String?,
);

Map<String, dynamic> _$UnavailableItemsModelToJson(
  UnavailableItemsModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'reason': _$ReorderCheckReasonEnumMap[instance.reason],
  'productName': instance.productName,
  'productImageUrl': instance.productImageUrl,
};

const _$ReorderCheckReasonEnumMap = {
  ReorderCheckReason.outOfStock: 'out_of_stock',
  ReorderCheckReason.productNotFound: 'product_not_found',
  ReorderCheckReason.notAvailableAtBranch: 'not_available_at_branch',
};
