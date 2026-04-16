// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) => ProductModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  description: json['description'] as String?,
  price: ProductModel._priceFromJson(json['price']),
  discount: json['discount'] as String?,
  couponCode: json['couponCode'] as String?,
  points: json['points'] as num?,
  categoryId: (json['categoryId'] as num?)?.toInt(),
  inStock: json['inStock'] as bool?,
  searchCount: (json['searchCount'] as num?)?.toInt(),
  category: json['category'] == null
      ? null
      : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
  productOptions: (json['productOptions'] as List<dynamic>?)
      ?.map((e) => ProductOptionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  oldPrice: json['old_price'] as num?,
  inWishlist: json['inWishlist'] as bool?,
  availabilityType: $enumDecodeNullable(
    _$ProductAvailabilityEnumMap,
    json['availabilityType'],
  ),
  availableBranchIds: (json['availableBranchIds'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  imageUrl: json['imageUrl'] as String?,
  isOffer: json['isOffer'] as bool?,
  productId: (json['productId'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  status: $enumDecodeNullable(_$ProductStatusEnumMap, json['status']),
  budgetBranches: (json['budgetBranches'] as List<dynamic>?)
      ?.map((e) => BudgetBranchesModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProductModelToJson(
  ProductModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'price': instance.price,
  'discount': instance.discount,
  'couponCode': instance.couponCode,
  'points': instance.points,
  'categoryId': instance.categoryId,
  'inStock': instance.inStock,
  'searchCount': instance.searchCount,
  'category': instance.category,
  'productOptions': instance.productOptions,
  'old_price': instance.oldPrice,
  'inWishlist': instance.inWishlist,
  'availabilityType': _$ProductAvailabilityEnumMap[instance.availabilityType],
  'availableBranchIds': instance.availableBranchIds,
  'imageUrl': instance.imageUrl,
  'isOffer': instance.isOffer,
  'productId': instance.productId,
  'status': _$ProductStatusEnumMap[instance.status],
  'budgetBranches': instance.budgetBranches,
};

const _$ProductAvailabilityEnumMap = {
  ProductAvailability.allBranches: 'all_branches',
  ProductAvailability.specificBranches: 'specific_branches',
};

const _$ProductStatusEnumMap = {
  ProductStatus.active: 'ACTIVE',
  ProductStatus.inActive: 'INACTIVE',
};

ProductOptionModel _$ProductOptionModelFromJson(Map<String, dynamic> json) =>
    ProductOptionModel(
      id: (json['id'] as num?)?.toInt(),
      productId: (json['productId'] as num?)?.toInt(),
      name: json['name'] as String?,
      required: json['required'] as bool?,
      multiple: json['multiple'] as bool?,
      choices: (json['choices'] as List<dynamic>?)
          ?.map((e) => ChoicesModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductOptionModelToJson(ProductOptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'name': instance.name,
      'required': instance.required,
      'multiple': instance.multiple,
      'choices': instance.choices,
    };

ChoicesModel _$ChoicesModelFromJson(Map<String, dynamic> json) => ChoicesModel(
  id: (json['id'] as num?)?.toInt(),
  optionId: (json['optionId'] as num?)?.toInt(),
  name: json['name'] as String?,
  priceModifier: json['priceModifier'] as String?,
);

Map<String, dynamic> _$ChoicesModelToJson(ChoicesModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'optionId': instance.optionId,
      'name': instance.name,
      'priceModifier': instance.priceModifier,
    };

BudgetBranchesModel _$BudgetBranchesModelFromJson(Map<String, dynamic> json) =>
    BudgetBranchesModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
    );

Map<String, dynamic> _$BudgetBranchesModelToJson(
  BudgetBranchesModel instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};
