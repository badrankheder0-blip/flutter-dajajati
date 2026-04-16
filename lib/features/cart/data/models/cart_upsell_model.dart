import 'package:dajajati/features/home/data/models/product_model.dart';
import 'package:json_annotation/json_annotation.dart';
part 'cart_upsell_model.g.dart';

@JsonSerializable()
class CartUpsellModel {
  final int? id;
  final int? productId;
  final ProductModel? product;
  final String? description;
  final String? introductoryText;
  final int? priority;
  final int? virtualQuantity;

  CartUpsellModel({
    this.id,
    this.productId,
    this.product,
    this.description,
    this.introductoryText,
    this.priority,
    this.virtualQuantity,
  });

  factory CartUpsellModel.fromJson(Map<String, dynamic> json) =>
      _$CartUpsellModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartUpsellModelToJson(this);
}
