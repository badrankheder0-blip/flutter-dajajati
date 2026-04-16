import 'package:dajajati/features/home/data/enum/ai_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ai_message_model.g.dart';

@JsonSerializable()
class AiMessageModel {
  final String? id;
  final AiRole? role;
  final String? text;
  final String? createdAt;

  AiMessageModel({this.id, this.role, this.text, this.createdAt});

  factory AiMessageModel.fromJson(Map<String, dynamic> json) =>
      _$AiMessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$AiMessageModelToJson(this);
}
