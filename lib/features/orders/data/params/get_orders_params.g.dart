// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_orders_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetOrdersParams _$GetOrdersParamsFromJson(Map<String, dynamic> json) =>
    GetOrdersParams(
      page: (json['page'] as num).toInt(),
      size: (json['size'] as num).toInt(),
      statusGroup: $enumDecode(_$OrderStatusGroupEnumMap, json['statusGroup']),
    );

Map<String, dynamic> _$GetOrdersParamsToJson(GetOrdersParams instance) =>
    <String, dynamic>{
      'page': instance.page,
      'size': instance.size,
      'statusGroup': _$OrderStatusGroupEnumMap[instance.statusGroup]!,
    };

const _$OrderStatusGroupEnumMap = {
  OrderStatusGroup.all: 'all',
  OrderStatusGroup.current: 'current',
  OrderStatusGroup.done: 'completed',
  OrderStatusGroup.canceled: 'canceled',
};
