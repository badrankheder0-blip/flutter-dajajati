import 'package:dajajati/features/address/data/mapper/address_mapper.dart';
import 'package:dajajati/features/address/data/models/address_model.dart';
import 'package:dajajati/features/auth/data/mapper/auth_mapper.dart';
import 'package:dajajati/features/auth/data/models/user_model.dart';
import 'package:dajajati/features/home/data/mapper/home_mapper.dart';
import 'package:dajajati/features/home/data/models/branch_model.dart';
import 'package:dajajati/features/home/data/models/product_model.dart';
import 'package:dajajati/features/orders/data/enum/delivery_status.dart';
import 'package:dajajati/features/orders/data/enum/order_status.dart';
import 'package:dajajati/features/orders/data/enum/order_status_group.dart';
import 'package:dajajati/features/orders/data/enum/reorder_check_reason.dart';
import 'package:dajajati/features/orders/data/models/cancel_reasone_model.dart';
import 'package:dajajati/features/orders/data/models/delivery_location_model.dart';
import 'package:dajajati/features/orders/data/models/order_model.dart';
import 'package:dajajati/features/orders/data/models/reorder_check_model.dart';
import 'package:dajajati/features/orders/domain/entities/cancel_reasone_entity.dart';
import 'package:dajajati/features/orders/domain/entities/delivery_location_entity.dart';
import 'package:dajajati/features/orders/domain/entities/order_entity.dart';
import 'package:dajajati/features/orders/domain/entities/reorder_check_entity.dart';

extension OrderProductOptionMapper on OrderProductOptionModel? {
  OrderProductOptionEntity toDomain() {
    return OrderProductOptionEntity(
      choiceId: this?.choiceId ?? 0,
      optionId: this?.optionId ?? 0,
      choiceName: this?.choiceName ?? '',
      optionName: this?.optionName ?? '',
      priceModifier: this?.priceModifier ?? 0,
    );
  }
}

extension OrderProductMapper on OrderProductModel? {
  OrderProductEntity toDomain() {
    return OrderProductEntity(
      id: this?.id ?? 0,
      orderId: this?.orderId ?? 0,
      productId: this?.productId ?? 0,
      branchId: this?.branchId ?? 0,
      quantity: this?.quantity ?? 0,
      price: this?.price ?? 0,
      selectedOptions:
          this?.selectedOptions?.map((e) => e.toDomain()).toList() ?? [],
      product: this?.product?.toDomain() ?? ProductModel().toDomain(),
      productImageUrl: this?.productImageUrl ?? '',
    );
  }
}

extension OrderMapper on OrderModel? {
  OrderEntity toDomain() {
    return OrderEntity(
      id: this?.id ?? 0,
      userId: this?.userId ?? '',
      userAddressId: this?.userAddressId ?? 0,
      totalAmount: this?.totalAmount ?? 0,
      totalAmountWithDeliveryFee: this?.totalAmountWithDeliveryFee ?? 0,
      deliveryFee: this?.deliveryFee ?? 0,
      discount: this?.discount ?? 0,
      couponId: this?.couponId ?? 0,
      status: this?.status ?? OrderStatus.rejected,
      branchId: this?.branchId ?? 0,
      isPickup: this?.isPickup ?? false,
      pickupTime: this?.pickupTime ?? '',
      suggestedBranchId: this?.suggestedBranchId ?? 0,
      estimatedDeliveryTime: this?.estimatedDeliveryTime ?? 0,
      deliveredAt: this?.deliveredAt ?? '',
      createdAt: this?.createdAt ?? '',
      updatedAt: this?.updatedAt ?? '',
      user: this?.user?.toDomain() ?? UserModel().toDomain(),
      branch: this?.branch?.toDomain() ?? BranchModel().toDomain(),
      userAddress: this?.userAddress?.toDomain() ?? AddressModel().toDomain(),
      items: this?.items?.map((e) => e.toDomain()).toList() ?? [],
      delivery: this?.delivery?.toDomain() ?? OrderDeliveryModel().toDomain(),
      statusGroup: this?.statusGroup ?? OrderStatusGroup.canceled,
      isRated: this?.isRated ?? false,
    );
  }
}

extension CancelReasoneMapper on CancelReasoneModel? {
  CancelReasoneEntity toDomain() {
    return CancelReasoneEntity(id: this?.id ?? '', label: this?.label ?? '');
  }
}

extension UnavailableItemsMapper on UnavailableItemsModel? {
  UnavailableItemsEntity toDomain() {
    return UnavailableItemsEntity(
      id: this?.id ?? 0,
      reason: this?.reason ?? ReorderCheckReason.productNotFound,
      productName: this?.productName ?? '',
      productImageUrl: this?.productImageUrl ?? '',
    );
  }
}

extension ReorderCheckMapper on ReorderCheckModel? {
  ReorderCheckEntity toDomain() {
    return ReorderCheckEntity(
      unavailableItems:
          this?.unavailableItems?.map((e) => e.toDomain()).toList() ?? [],
      message: this?.message ?? '',
    );
  }
}

extension OrderDeliveryMapper on OrderDeliveryModel? {
  OrderDeliveryEntity toDomain() {
    return OrderDeliveryEntity(
      id: this?.id ?? 0,
      orderId: this?.orderId ?? 0,
      deliveryBoyId: this?.deliveryBoyId ?? '',
      status: this?.status ?? DeliveryStatus.pending,
      assignedAt: this?.assignedAt ?? '',
      completedAt: this?.completedAt ?? '',
      deliveryBoyUser:
          this?.deliveryBoyUser?.toDomain() ?? DeliveryUserModel().toDomain(),
    );
  }
}

extension DeliveryUserMapper on DeliveryUserModel? {
  DeliveryUserEntity toDomain() {
    return DeliveryUserEntity(
      id: this?.id ?? '',
      name: this?.name ?? '',
      countryCode: this?.countryCode ?? '',
      phoneNumber: this?.phoneNumber ?? '',
    );
  }
}

extension DeliveryLocationMapper on DeliveryLocationModel? {
  DeliveryLocationEntity toDomain() {
    return DeliveryLocationEntity(
      latitude: this?.latitude ?? 0,
      longitude: this?.longitude ?? 0,
      accuracy: this?.accuracy ?? 0,
    );
  }
}
