// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchParams _$SearchParamsFromJson(Map<String, dynamic> json) => SearchParams(
  page: (json['page'] as num?)?.toInt(),
  size: (json['size'] as num?)?.toInt(),
  q: json['q'] as String?,
  categoryId: (json['categoryId'] as num?)?.toInt(),
  branchId: (json['branchId'] as num?)?.toInt(),
);

Map<String, dynamic> _$SearchParamsToJson(SearchParams instance) =>
    <String, dynamic>{
      'page': ?instance.page,
      'size': ?instance.size,
      'q': ?instance.q,
      'categoryId': ?instance.categoryId,
      'branchId': ?instance.branchId,
    };
