class AiResponseEntity {
  final String conversationId;
  final String userMessage;
  final String botMessage;

  AiResponseEntity({
    required this.conversationId,
    required this.userMessage,
    required this.botMessage,
  });
}
