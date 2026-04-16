import 'package:dajajati/features/address/domain/entities/address_entity.dart';
import 'package:dajajati/features/auth/domain/entities/user_entity.dart';
import 'package:dajajati/features/home/domain/entities/branch_entity.dart';
import 'package:dajajati/features/home/domain/entities/product_entity.dart';
import 'package:dajajati/features/orders/data/enum/delivery_status.dart';
import 'package:dajajati/features/orders/data/enum/order_status.dart';
import 'package:dajajati/features/orders/data/enum/order_status_group.dart';

class OrderEntity {
  final int id;
  final String userId;
  final int userAddressId;
  final num totalAmount;
  final num totalAmountWithDeliveryFee;
  final num deliveryFee;
  final num discount;
  final int couponId;
  final OrderStatus status;
  final int branchId;
  final bool isPickup;
  final String pickupTime;
  final int suggestedBranchId;
  final num estimatedDeliveryTime;
  final String deliveredAt;
  final String createdAt;
  final String updatedAt;
  final UserEntity user;
  final BranchEntity branch;
  final AddressEntity userAddress;
  final List<OrderProductEntity> items;
  final OrderDeliveryEntity delivery;
  final OrderStatusGroup statusGroup;
  final bool isRated;

  OrderEntity({
    required this.id,
    required this.userId,
    required this.userAddressId,
    required this.totalAmount,
    required this.totalAmountWithDeliveryFee,
    required this.deliveryFee,
    required this.discount,
    required this.couponId,
    required this.status,
    required this.branchId,
    required this.isPickup,
    required this.pickupTime,
    required this.suggestedBranchId,
    required this.estimatedDeliveryTime,
    required this.deliveredAt,
    required this.createdAt,
    required this.updatedAt,
    required this.user,
    required this.branch,
    required this.userAddress,
    required this.items,
    required this.delivery,
    required this.statusGroup,
    required this.isRated,
  });
}

class OrderProductEntity {
  final int id;
  final int orderId;
  final int productId;
  final int branchId;
  final int quantity;
  final num price;
  final List<OrderProductOptionEntity> selectedOptions;
  final ProductEntity product;
  final String productImageUrl;

  OrderProductEntity({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.branchId,
    required this.quantity,
    required this.price,
    required this.selectedOptions,
    required this.product,
    required this.productImageUrl,
  });
}

class OrderProductOptionEntity {
  final int choiceId;
  final int optionId;
  final String choiceName;
  final String optionName;
  final num priceModifier;

  OrderProductOptionEntity({
    required this.choiceId,
    required this.optionId,
    required this.choiceName,
    required this.optionName,
    required this.priceModifier,
  });
}

class OrderDeliveryEntity {
  final int id;
  final int orderId;
  final String deliveryBoyId;
  final DeliveryStatus status;
  final String assignedAt;
  final String completedAt;
  final DeliveryUserEntity deliveryBoyUser;

  OrderDeliveryEntity({
    required this.id,
    required this.orderId,
    required this.deliveryBoyId,
    required this.status,
    required this.assignedAt,
    required this.completedAt,
    required this.deliveryBoyUser,
  });
}

class DeliveryUserEntity {
  final String id;
  final String name;
  final String phoneNumber;
  final String countryCode;

  DeliveryUserEntity({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.countryCode,
  });
}
