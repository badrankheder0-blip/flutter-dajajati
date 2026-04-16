class AiConversationEntity {
  final String id;
  final String title;
  final String openaiConversationId;
  final String createdAt;
  final String updatedAt;

  AiConversationEntity({
    required this.id,
    required this.title,
    required this.openaiConversationId,
    required this.createdAt,
    required this.updatedAt,
  });
}
