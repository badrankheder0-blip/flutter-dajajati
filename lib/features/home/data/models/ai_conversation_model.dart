import 'package:json_annotation/json_annotation.dart';
part 'ai_conversation_model.g.dart';

@JsonSerializable()
class AiConversationModel {
  final String? id;
  final String? title;
  final String? openaiConversationId;
  final String? createdAt;
  final String? updatedAt;

  AiConversationModel({
    required this.id,
    required this.title,
    required this.openaiConversationId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AiConversationModel.fromJson(Map<String, dynamic> json) =>
      _$AiConversationModelFromJson(json);

  Map<String, dynamic> toJson() => _$AiConversationModelToJson(this);
}
