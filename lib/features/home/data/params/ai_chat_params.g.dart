// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_chat_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiChatParams _$AiChatParamsFromJson(Map<String, dynamic> json) => AiChatParams(
  conversationId: json['conversationId'] as String?,
  message: json['message'] as String,
);

Map<String, dynamic> _$AiChatParamsToJson(AiChatParams instance) =>
    <String, dynamic>{
      'conversationId': instance.conversationId,
      'message': instance.message,
    };
