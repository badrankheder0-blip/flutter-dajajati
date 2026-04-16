import 'package:json_annotation/json_annotation.dart';

part 'validate_cart_params.g.dart';

@JsonSerializable()
class ValidateCartParams {
  final List<int> productIds;

  ValidateCartParams({required this.productIds});

  factory ValidateCartParams.fromJson(Map<String, dynamic> json) =>
      _$ValidateCartParamsFromJson(json);

  Map<String, dynamic> toJson() => _$ValidateCartParamsToJson(this);
}
