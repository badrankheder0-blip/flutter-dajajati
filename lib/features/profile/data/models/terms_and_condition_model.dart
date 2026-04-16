import 'package:json_annotation/json_annotation.dart';

part 'terms_and_condition_model.g.dart';

@JsonSerializable()
class TermsAndConditionModel {
  final int? id;
  final String? title;
  final String? content;
  final String? version;

  TermsAndConditionModel({this.id, this.title, this.content, this.version});

  factory TermsAndConditionModel.fromJson(Map<String, dynamic> json) =>
      _$TermsAndConditionModelFromJson(json);

  Map<String, dynamic> toJson() => _$TermsAndConditionModelToJson(this);
}
