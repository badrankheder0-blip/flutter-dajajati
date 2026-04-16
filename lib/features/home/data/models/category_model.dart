import 'package:dajajati/features/home/data/models/product_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'category_model.g.dart';

@JsonSerializable()
class CategoryModel {
  final int? id;
  final String? name;
  final String? description;
  final String? icon;
  final String? iconUrl;
  final List<ProductModel>? products;

  CategoryModel({
    this.id,
    this.name,
    this.description,
    this.icon,
    this.iconUrl,
    this.products,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}
