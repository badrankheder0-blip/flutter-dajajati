// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BranchModel _$BranchModelFromJson(Map<String, dynamic> json) => BranchModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  address: json['address'] as String?,
  location: json['location'] as String?,
  image: json['image'] as String?,
  latitude: json['latitude'] as String?,
  longitude: json['longitude'] as String?,
  phone: json['phone'] as String?,
  isCongested: json['isCongested'] as bool?,
  congestionExtraMinutes: json['congestionExtraMinutes'] as num?,
  isOpen: json['isOpen'] as bool?,
  imageUrl: json['imageUrl'] as String?,
  status: $enumDecodeNullable(_$BranchStatusEnumMap, json['status']),
);

Map<String, dynamic> _$BranchModelToJson(BranchModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'location': instance.location,
      'image': instance.image,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'phone': instance.phone,
      'isCongested': instance.isCongested,
      'congestionExtraMinutes': instance.congestionExtraMinutes,
      'isOpen': instance.isOpen,
      'imageUrl': instance.imageUrl,
      'status': _$BranchStatusEnumMap[instance.status],
    };

const _$BranchStatusEnumMap = {
  BranchStatus.closed: 'Closed',
  BranchStatus.open: 'Open',
  BranchStatus.mediumPressure: 'MediumPressure',
  BranchStatus.highPressure: 'HighPressure',
  BranchStatus.ready: 'Ready',
};
