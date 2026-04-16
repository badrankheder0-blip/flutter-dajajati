import 'package:dajajati/features/offers/data/enum/offer_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'cart_model.g.dart';

@JsonSerializable()
class CartModel {
  final String? cartId;
  final List<CartItemModel>? items;
  final CartTotalsModel? totals;
  final List<CartAppliedOfferModel>? appliedOffers;

  CartModel({this.cartId, this.items, this.totals, this.appliedOffers});

  factory CartModel.fromJson(Map<String, dynamic> json) =>
      _$CartModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartModelToJson(this);
}

@JsonSerializable()
class CartItemModel {
  final int? id;
  final int? productId;
  final String? productName;
  final String? productImage;
  final int? quantity;
  final String? originalUnitPrice;
  final String? finalUnitPrice;
  final int? offerId;
  final CartItemMetaModel? meta;
  final String? lineTotal;
  final String? lineDiscount;

  CartItemModel({
    this.id,
    this.productId,
    this.productName,
    this.quantity,
    this.originalUnitPrice,
    this.finalUnitPrice,
    this.offerId,
    this.meta,
    this.lineTotal,
    this.lineDiscount,
    this.productImage,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) =>
      _$CartItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartItemModelToJson(this);
}

@JsonSerializable()
class CartItemMetaModel {
  final bool? isFree;
  final int? freeQuantity;
  final String? reason;

  CartItemMetaModel({this.isFree, this.freeQuantity, this.reason});

  factory CartItemMetaModel.fromJson(Map<String, dynamic> json) =>
      _$CartItemMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartItemMetaModelToJson(this);
}

@JsonSerializable()
class CartTotalsModel {
  final String? subtotalOriginal;
  final String? subtotalFinal;
  final String? discountTotal;
  final String? deliveryFee;
  final String? total;

  CartTotalsModel({
    this.subtotalOriginal,
    this.subtotalFinal,
    this.discountTotal,
    this.deliveryFee,
    this.total,
  });

  factory CartTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$CartTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartTotalsModelToJson(this);
}

@JsonSerializable()
class CartAppliedOfferModel {
  final int? offerId;
  final String? offerName;
  final OfferType? type;
  final String? discountAmount;

  CartAppliedOfferModel({
    this.offerId,
    this.offerName,
    this.type,
    this.discountAmount,
  });

  factory CartAppliedOfferModel.fromJson(Map<String, dynamic> json) =>
      _$CartAppliedOfferModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartAppliedOfferModelToJson(this);
}
