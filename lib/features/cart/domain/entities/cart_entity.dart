import 'package:dajajati/features/offers/data/enum/offer_type.dart';

class CartEntity {
  final String cartId;
  final List<CartItemEntity> items;
  final CartTotalsEntity totals;
  final List<CartAppliedOfferEntity> appliedOffers;

  CartEntity({
    required this.cartId,
    required this.items,
    required this.totals,
    required this.appliedOffers,
  });
}

class CartItemEntity {
  final int id;
  final int productId;
  final String productName;
  final String productImage;
  final int quantity;
  final String originalUnitPrice;
  final String finalUnitPrice;
  final int offerId;
  final CartItemMetaEntity meta;
  final String lineTotal;
  final String lineDiscount;

  CartItemEntity({
    required this.id,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.originalUnitPrice,
    required this.finalUnitPrice,
    required this.offerId,
    required this.meta,
    required this.lineTotal,
    required this.lineDiscount,
    required this.productImage,
  });

  CartItemEntity copyWith({
    int? id,
    int? productId,
    String? productName,
    int? quantity,
    String? originalUnitPrice,
    String? finalUnitPrice,
    int? offerId,
    CartItemMetaEntity? meta,
    String? lineTotal,
    String? lineDiscount,
    String? productImage,
  }) {
    return CartItemEntity(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      quantity: quantity ?? this.quantity,
      originalUnitPrice: originalUnitPrice ?? this.originalUnitPrice,
      finalUnitPrice: finalUnitPrice ?? this.finalUnitPrice,
      offerId: offerId ?? this.offerId,
      meta: meta ?? this.meta,
      lineTotal: lineTotal ?? this.lineTotal,
      lineDiscount: lineDiscount ?? this.lineDiscount,
      productImage: productImage ?? this.productImage,
    );
  }
}

class CartItemMetaEntity {
  final bool isFree;
  final int freeQuantity;
  final String reason;

  CartItemMetaEntity({
    required this.isFree,
    required this.freeQuantity,
    required this.reason,
  });
}

class CartTotalsEntity {
  final String subtotalOriginal;
  final String subtotalFinal;
  final String discountTotal;
  final String deliveryFee;
  final String total;

  CartTotalsEntity({
    required this.subtotalOriginal,
    required this.subtotalFinal,
    required this.discountTotal,
    required this.deliveryFee,
    required this.total,
  });
}

class CartAppliedOfferEntity {
  final int offerId;
  final String offerName;
  final OfferType type;
  final String discountAmount;

  CartAppliedOfferEntity({
    required this.offerId,
    required this.offerName,
    required this.type,
    required this.discountAmount,
  });
}
