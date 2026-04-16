import 'package:dajajati/features/cart/data/models/cart_upsell_model.dart';
import 'package:dajajati/features/cart/data/models/check_coupon_model.dart';
import 'package:dajajati/features/cart/data/models/delivery_cost_model.dart';
import 'package:dajajati/features/cart/data/models/validate_cart_model.dart';
import 'package:dajajati/features/cart/domain/entities/cart_upsell_entity.dart';
import 'package:dajajati/features/cart/domain/entities/check_coupon_entity.dart';
import 'package:dajajati/features/cart/domain/entities/delivery_cost_entity.dart';
import 'package:dajajati/features/cart/domain/entities/validate_cart_entity.dart';
import 'package:dajajati/features/home/data/enum/coupon_status.dart';
import 'package:dajajati/features/home/data/mapper/home_mapper.dart';
import 'package:dajajati/features/home/data/models/point_store_model.dart';
import 'package:dajajati/features/home/data/models/product_model.dart';
import 'package:dajajati/features/cart/data/models/cart_model.dart';
import 'package:dajajati/features/cart/domain/entities/cart_entity.dart';
import 'package:dajajati/features/offers/data/enum/offer_type.dart';

extension DeliveryCostMapper on DeliveryCostModel? {
  DeliveryCostEntity toDomain() {
    return DeliveryCostEntity(
      inZone: this?.inZone ?? false,
      branchId: this?.branchId ?? 0,
      branchName: this?.branchName ?? '',
      zoneId: this?.zoneId ?? 0,
      zoneName: this?.zoneName ?? '',
      deliveryFee: this?.deliveryFee ?? 0,
      estimatedDeliveryTimeMinutes: this?.estimatedDeliveryTimeMinutes ?? 0,
      distanceKm: this?.distanceKm ?? 0,
      message: this?.message ?? '',
    );
  }
}

extension CartUpsellMapper on CartUpsellModel? {
  CartUpsellEntity toDomain() {
    return CartUpsellEntity(
      id: this?.id ?? 0,
      productId: this?.productId ?? 0,
      product: this?.product?.toDomain() ?? ProductModel().toDomain(),
      description: this?.description ?? '',
      introductoryText: this?.introductoryText ?? '',
      priority: this?.priority ?? 0,
      virtualQuantity: 0,
    );
  }
}

extension ValidateCartMapper on ValidateCartModel? {
  ValidateCartEntity toDomain() {
    return ValidateCartEntity(
      isValid: this?.isValid ?? false,
      warnings: this?.warnings ?? [],
    );
  }
}

extension CheckCouponMapper on CheckCouponModel? {
  CheckCouponEntity toDomain() {
    return CheckCouponEntity(
      id: this?.id ?? 0,
      code: this?.code ?? '',
      status: this?.status ?? CouponStatus.notActive,
      remainingUses: this?.remainingUses ?? 0,
      reward: this?.reward?.toDomain() ?? PointStoreModel().toDomain(),
    );
  }
}

extension CartMapper on CartModel? {
  CartEntity toDomain() {
    return CartEntity(
      cartId: this?.cartId ?? '',
      items: this?.items?.map((e) => e.toDomain()).toList() ?? [],
      totals: this?.totals?.toDomain() ?? CartTotalsModel().toDomain(),
      appliedOffers:
          this?.appliedOffers?.map((e) => e.toDomain()).toList() ?? [],
    );
  }
}

extension CartItemMapper on CartItemModel? {
  CartItemEntity toDomain() {
    return CartItemEntity(
      id: this?.id ?? 0,
      productId: this?.productId ?? 0,
      productName: this?.productName ?? '',
      quantity: this?.quantity ?? 0,
      originalUnitPrice: this?.originalUnitPrice ?? '',
      finalUnitPrice: this?.finalUnitPrice ?? '',
      offerId: this?.offerId ?? 0,
      meta: this?.meta?.toDomain() ?? CartItemMetaModel().toDomain(),
      lineTotal: this?.lineTotal ?? '',
      lineDiscount: this?.lineDiscount ?? '',
      productImage: this?.productImage ?? '',
    );
  }
}

extension CartItemMetaMapper on CartItemMetaModel? {
  CartItemMetaEntity toDomain() {
    return CartItemMetaEntity(
      isFree: this?.isFree ?? false,
      freeQuantity: this?.freeQuantity ?? 0,
      reason: this?.reason ?? '',
    );
  }
}

extension CartTotalsMapper on CartTotalsModel? {
  CartTotalsEntity toDomain() {
    return CartTotalsEntity(
      subtotalOriginal: this?.subtotalOriginal ?? '',
      subtotalFinal: this?.subtotalFinal ?? '',
      discountTotal: this?.discountTotal ?? '',
      deliveryFee: this?.deliveryFee ?? '',
      total: this?.total ?? '',
    );
  }
}

extension CartAppliedOfferMapper on CartAppliedOfferModel? {
  CartAppliedOfferEntity toDomain() {
    return CartAppliedOfferEntity(
      offerId: this?.offerId ?? 0,
      offerName: this?.offerName ?? '',
      type: this?.type ?? OfferType.referralReward,
      discountAmount: this?.discountAmount ?? '',
    );
  }
}
