// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiResponseModel _$AiResponseModelFromJson(Map<String, dynamic> json) =>
    AiResponseModel(
      conversationId: json['conversation_id'] as String?,
      userMessage: json['user_message'] as String?,
      botMessage: json['bot_message'] as String?,
    );

Map<String, dynamic> _$AiResponseModelToJson(AiResponseModel instance) =>
    <String, dynamic>{
      'conversation_id': instance.conversationId,
      'user_message': instance.userMessage,
      'bot_message': instance.botMessage,
    };
