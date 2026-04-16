import 'package:json_annotation/json_annotation.dart';
part 'faqs_model.g.dart';

@JsonSerializable()
class FaqsModel {
  final int? id;
  final String? question;
  final String? answer;
  final int? order;
  final bool? active;

  FaqsModel({this.id, this.question, this.answer, this.order, this.active});

  factory FaqsModel.fromJson(Map<String, dynamic> json) =>
      _$FaqsModelFromJson(json);

  Map<String, dynamic> toJson() => _$FaqsModelToJson(this);
}
