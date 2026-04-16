import 'package:json_annotation/json_annotation.dart';

part 'validate_cart_model.g.dart';

@JsonSerializable()
class ValidateCartModel {
  final bool? isValid;
  final List<String>? warnings;

  ValidateCartModel({this.isValid, this.warnings});

  factory ValidateCartModel.fromJson(Map<String, dynamic> json) =>
      _$ValidateCartModelFromJson(json);

  Map<String, dynamic> toJson() => _$ValidateCartModelToJson(this);
}
