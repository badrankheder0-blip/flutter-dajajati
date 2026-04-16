class FaqsEntity {
  final int id;
  final String question;
  final String answer;
  final int order;
  final bool active;

  FaqsEntity({
    required this.id,
    required this.question,
    required this.answer,
    required this.order,
    required this.active,
  });
}
