import 'package:json_annotation/json_annotation.dart';
import 'package:dajajati/features/cart/data/params/add_item_to_cart_params.dart';

part 'update_item_in_cart_params.g.dart';

@JsonSerializable()
class UpdateItemInCartParams {
  final int? quantity;
  final List<SelectedOptionParams>? selectedOptions;

  UpdateItemInCartParams({this.quantity, this.selectedOptions});

  factory UpdateItemInCartParams.fromJson(Map<String, dynamic> json) =>
      _$UpdateItemInCartParamsFromJson(json);
  Map<String, dynamic> toJson() => _$UpdateItemInCartParamsToJson(this);
}
