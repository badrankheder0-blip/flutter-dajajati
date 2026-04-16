// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_conversation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiConversationModel _$AiConversationModelFromJson(Map<String, dynamic> json) =>
    AiConversationModel(
      id: json['id'] as String?,
      title: json['title'] as String?,
      openaiConversationId: json['openaiConversationId'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$AiConversationModelToJson(
  AiConversationModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'openaiConversationId': instance.openaiConversationId,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};
