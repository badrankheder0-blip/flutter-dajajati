import 'package:json_annotation/json_annotation.dart';

part 'cancel_reasone_model.g.dart';

@JsonSerializable()
class CancelReasoneModel {
  final String? id;
  final String? label;

  CancelReasoneModel({this.id, this.label});

  factory CancelReasoneModel.fromJson(Map<String, dynamic> json) =>
      _$CancelReasoneModelFromJson(json);

  Map<String, dynamic> toJson() => _$CancelReasoneModelToJson(this);
}
