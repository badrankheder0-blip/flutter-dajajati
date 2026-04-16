import 'package:json_annotation/json_annotation.dart';

part 'ai_chat_params.g.dart';

@JsonSerializable()
class AiChatParams {
  final String? conversationId;
  final String message;

  AiChatParams({this.conversationId, required this.message});

  factory AiChatParams.fromJson(Map<String, dynamic> json) =>
      _$AiChatParamsFromJson(json);

  Map<String, dynamic> toJson() => _$AiChatParamsToJson(this);
}
