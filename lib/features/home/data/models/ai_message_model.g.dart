// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiMessageModel _$AiMessageModelFromJson(Map<String, dynamic> json) =>
    AiMessageModel(
      id: json['id'] as String?,
      role: $enumDecodeNullable(_$AiRoleEnumMap, json['role']),
      text: json['text'] as String?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$AiMessageModelToJson(AiMessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role': _$AiRoleEnumMap[instance.role],
      'text': instance.text,
      'createdAt': instance.createdAt,
    };

const _$AiRoleEnumMap = {AiRole.user: 'user', AiRole.assistant: 'assistant'};
