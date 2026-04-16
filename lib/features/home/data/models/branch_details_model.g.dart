// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BranchDetailsModel _$BranchDetailsModelFromJson(Map<String, dynamic> json) =>
    BranchDetailsModel(
      branch: json['branch'] == null
          ? null
          : BranchModel.fromJson(json['branch'] as Map<String, dynamic>),
      categories: (json['categories'] as List<dynamic>?)
          ?.map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BranchDetailsModelToJson(BranchDetailsModel instance) =>
    <String, dynamic>{
      'branch': instance.branch,
      'categories': instance.categories,
    };
