import 'package:json_annotation/json_annotation.dart';

part 'ai_response_model.g.dart';

@JsonSerializable()
class AiResponseModel {
  @JsonKey(name: 'conversation_id')
  final String? conversationId;
  @JsonKey(name: 'user_message')
  final String? userMessage;
  @JsonKey(name: 'bot_message')
  final String? botMessage;

  AiResponseModel({this.conversationId, this.userMessage, this.botMessage});

  factory AiResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AiResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AiResponseModelToJson(this);
}
