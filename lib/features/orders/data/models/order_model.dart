import 'package:dajajati/features/address/data/models/address_model.dart';
import 'package:dajajati/features/auth/data/models/user_model.dart';
import 'package:dajajati/features/home/data/models/branch_model.dart';
import 'package:dajajati/features/home/data/models/product_model.dart';
import 'package:dajajati/features/orders/data/enum/delivery_status.dart';
import 'package:dajajati/features/orders/data/enum/order_status.dart';
import 'package:dajajati/features/orders/data/enum/order_status_group.dart';
import 'package:json_annotation/json_annotation.dart';

part 'order_model.g.dart';

@JsonSerializable()
class OrderModel {
  final int? id;
  final String? userId;
  final int? userAddressId;
  final num? totalAmount;
  final num? totalAmountWithDeliveryFee;
  final num? deliveryFee;
  final num? discount;
  final int? couponId;
  final OrderStatus? status;
  final int? branchId;
  final bool? isPickup;
  final String? pickupTime;
  final int? suggestedBranchId;
  final num? estimatedDeliveryTime;
  final String? deliveredAt;
  final String? createdAt;
  final String? updatedAt;
  final UserModel? user;
  final BranchModel? branch;
  final AddressModel? userAddress;
  final List<OrderProductModel>? items;
  final OrderDeliveryModel? delivery;
  final OrderStatusGroup? statusGroup;
  final bool? isRated;

  OrderModel({
    this.id,
    this.userId,
    this.userAddressId,
    this.totalAmount,
    this.totalAmountWithDeliveryFee,
    this.deliveryFee,
    this.discount,
    this.couponId,
    this.status,
    this.branchId,
    this.isPickup,
    this.pickupTime,
    this.suggestedBranchId,
    this.estimatedDeliveryTime,
    this.deliveredAt,
    this.createdAt,
    this.updatedAt,
    this.user,
    this.branch,
    this.userAddress,
    this.items,
    this.delivery,
    this.statusGroup,
    this.isRated,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderModelToJson(this);
}

@JsonSerializable()
class OrderProductModel {
  final int? id;
  final int? orderId;
  final int? productId;
  final int? branchId;
  final int? quantity;
  final num? price;
  final List<OrderProductOptionModel>? selectedOptions;
  final ProductModel? product;
  final String? productImageUrl;

  OrderProductModel({
    this.id,
    this.orderId,
    this.productId,
    this.branchId,
    this.quantity,
    this.price,
    this.selectedOptions,
    this.product,
    this.productImageUrl,
  });

  factory OrderProductModel.fromJson(Map<String, dynamic> json) =>
      _$OrderProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderProductModelToJson(this);
}

@JsonSerializable()
class OrderProductOptionModel {
  final int? choiceId;
  final int? optionId;
  final String? choiceName;
  final String? optionName;
  final num? priceModifier;

  OrderProductOptionModel({
    this.choiceId,
    this.optionId,
    this.choiceName,
    this.optionName,
    this.priceModifier,
  });

  factory OrderProductOptionModel.fromJson(Map<String, dynamic> json) =>
      _$OrderProductOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderProductOptionModelToJson(this);
}

@JsonSerializable()
class OrderDeliveryModel {
  final int? id;
  final int? orderId;
  final String? deliveryBoyId;
  final DeliveryStatus? status;
  final String? assignedAt;
  final String? completedAt;
  final DeliveryUserModel? deliveryBoyUser;

  OrderDeliveryModel({
    this.id,
    this.orderId,
    this.deliveryBoyId,
    this.status,
    this.assignedAt,
    this.completedAt,
    this.deliveryBoyUser,
  });

  factory OrderDeliveryModel.fromJson(Map<String, dynamic> json) =>
      _$OrderDeliveryModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDeliveryModelToJson(this);
}

@JsonSerializable()
class DeliveryUserModel {
  final String? id;
  final String? name;
  final String? countryCode;
  final String? phoneNumber;

  DeliveryUserModel({this.id, this.name, this.phoneNumber, this.countryCode});

  factory DeliveryUserModel.fromJson(Map<String, dynamic> json) =>
      _$DeliveryUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryUserModelToJson(this);
}
