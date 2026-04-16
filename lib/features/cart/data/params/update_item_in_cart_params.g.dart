// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_item_in_cart_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateItemInCartParams _$UpdateItemInCartParamsFromJson(
  Map<String, dynamic> json,
) => UpdateItemInCartParams(
  quantity: (json['quantity'] as num?)?.toInt(),
  selectedOptions: (json['selectedOptions'] as List<dynamic>?)
      ?.map((e) => SelectedOptionParams.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$UpdateItemInCartParamsToJson(
  UpdateItemInCartParams instance,
) => <String, dynamic>{
  'quantity': instance.quantity,
  'selectedOptions': instance.selectedOptions,
};
