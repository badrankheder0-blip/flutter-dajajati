// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'terms_and_condition_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TermsAndConditionModel _$TermsAndConditionModelFromJson(
  Map<String, dynamic> json,
) => TermsAndConditionModel(
  id: (json['id'] as num?)?.toInt(),
  title: json['title'] as String?,
  content: json['content'] as String?,
  version: json['version'] as String?,
);

Map<String, dynamic> _$TermsAndConditionModelToJson(
  TermsAndConditionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'content': instance.content,
  'version': instance.version,
};
