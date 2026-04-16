import 'package:dajajati/features/home/data/enum/ai_role.dart';

class AiMessageEntity {
  final String id;
  final AiRole role;
  final String text;
  final String createdAt;

  AiMessageEntity({
    required this.id,
    required this.role,
    required this.text,
    required this.createdAt,
  });
}
