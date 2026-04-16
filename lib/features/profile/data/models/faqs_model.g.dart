// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'faqs_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FaqsModel _$FaqsModelFromJson(Map<String, dynamic> json) => FaqsModel(
  id: (json['id'] as num?)?.toInt(),
  question: json['question'] as String?,
  answer: json['answer'] as String?,
  order: (json['order'] as num?)?.toInt(),
  active: json['active'] as bool?,
);

Map<String, dynamic> _$FaqsModelToJson(FaqsModel instance) => <String, dynamic>{
  'id': instance.id,
  'question': instance.question,
  'answer': instance.answer,
  'order': instance.order,
  'active': instance.active,
};
