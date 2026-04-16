import 'package:dajajati/features/home/data/enum/product_availability.dart';
import 'package:dajajati/features/home/data/enum/product_status.dart';

import 'category_entity.dart';

class ProductEntity {
  final int id;
  final String name;
  final String description;
  final num price;
  final String discount;
  final String couponCode;
  final num points;
  final int categoryId;
  final bool inStock;
  final int searchCount;
  final CategoryEntity category;
  final List<ProductOptionEntity> productOptions;
  final num oldPrice;
  final bool inWishlist;
  final ProductAvailability availabilityType;
  final List<int> availableBranchIds;
  final String imageUrl;
  final bool isOffer;
  final List<int> productId;
  final List<BudgetBranchesEntity> budgetBranches;
  final ProductStatus status;

  ProductEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.discount,
    required this.couponCode,
    required this.points,
    required this.categoryId,
    required this.inStock,
    required this.searchCount,
    required this.category,
    required this.productOptions,
    required this.oldPrice,
    required this.inWishlist,
    required this.availabilityType,
    required this.availableBranchIds,
    required this.imageUrl,
    required this.isOffer,
    required this.productId,
    required this.budgetBranches,
    required this.status,
  });
}

class ProductOptionEntity {
  final int id;
  final int productId;
  final String name;
  final bool required;
  final bool multiple;
  final List<ChoicesEntity> choices;

  ProductOptionEntity({
    required this.id,
    required this.productId,
    required this.name,
    required this.required,
    required this.multiple,
    required this.choices,
  });
}

class ChoicesEntity {
  final int id;
  final int optionId;
  final String name;
  final String priceModifier;

  ChoicesEntity({
    required this.id,
    required this.optionId,
    required this.name,
    required this.priceModifier,
  });
}

class BudgetBranchesEntity {
  final int id;
  final String name;

  BudgetBranchesEntity({required this.id, required this.name});
}
