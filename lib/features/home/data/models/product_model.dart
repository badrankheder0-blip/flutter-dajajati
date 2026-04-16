import 'package:dajajati/features/home/data/enum/product_availability.dart';
import 'package:dajajati/features/home/data/enum/product_status.dart';
import 'package:dajajati/features/home/data/models/category_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'product_model.g.dart';

@JsonSerializable()
class ProductModel {
  final int? id;
  final String? name;
  final String? description;
  @JsonKey(fromJson: _priceFromJson)
  final num? price;
  final String? discount;
  final String? couponCode;
  final num? points;
  final int? categoryId;
  final bool? inStock;
  final int? searchCount;
  final CategoryModel? category;
  final List<ProductOptionModel>? productOptions;
  @JsonKey(name: 'old_price')
  final num? oldPrice;
  final bool? inWishlist;
  final ProductAvailability? availabilityType;
  final List<int>? availableBranchIds;
  final String? imageUrl;
  final bool? isOffer;
  final List<int>? productId;
  final ProductStatus? status;
  final List<BudgetBranchesModel>? budgetBranches;

  ProductModel({
    this.id,
    this.name,
    this.description,
    this.price,
    this.discount,
    this.couponCode,
    this.points,
    this.categoryId,
    this.inStock,
    this.searchCount,
    this.category,
    this.productOptions,
    this.oldPrice,
    this.inWishlist,
    this.availabilityType,
    this.availableBranchIds,
    this.imageUrl,
    this.isOffer,
    this.productId,
    this.status,
    this.budgetBranches,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);

  static num? _priceFromJson(dynamic value) {
    if (value == null) return null;

    if (value is num) return value;

    if (value is String) {
      return num.tryParse(value);
    }

    return null;
  }
}

@JsonSerializable()
class ProductOptionModel {
  final int? id;
  final int? productId;
  final String? name;
  final bool? required;
  final bool? multiple;
  final List<ChoicesModel>? choices;

  ProductOptionModel({
    this.id,
    this.productId,
    this.name,
    this.required,
    this.multiple,
    this.choices,
  });

  factory ProductOptionModel.fromJson(Map<String, dynamic> json) =>
      _$ProductOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductOptionModelToJson(this);
}

@JsonSerializable()
class ChoicesModel {
  final int? id;
  final int? optionId;
  final String? name;
  final String? priceModifier;

  ChoicesModel({this.id, this.optionId, this.name, this.priceModifier});

  factory ChoicesModel.fromJson(Map<String, dynamic> json) =>
      _$ChoicesModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChoicesModelToJson(this);
}

@JsonSerializable()
class BudgetBranchesModel {
  final int? id;
  final String? name;

  BudgetBranchesModel({this.id, this.name});

  factory BudgetBranchesModel.fromJson(Map<String, dynamic> json) =>
      _$BudgetBranchesModelFromJson(json);

  Map<String, dynamic> toJson() => _$BudgetBranchesModelToJson(this);
}
