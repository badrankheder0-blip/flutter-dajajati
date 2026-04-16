// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => OrderModel(
  id: (json['id'] as num?)?.toInt(),
  userId: json['userId'] as String?,
  userAddressId: (json['userAddressId'] as num?)?.toInt(),
  totalAmount: json['totalAmount'] as num?,
  totalAmountWithDeliveryFee: json['totalAmountWithDeliveryFee'] as num?,
  deliveryFee: json['deliveryFee'] as num?,
  discount: json['discount'] as num?,
  couponId: (json['couponId'] as num?)?.toInt(),
  status: $enumDecodeNullable(_$OrderStatusEnumMap, json['status']),
  branchId: (json['branchId'] as num?)?.toInt(),
  isPickup: json['isPickup'] as bool?,
  pickupTime: json['pickupTime'] as String?,
  suggestedBranchId: (json['suggestedBranchId'] as num?)?.toInt(),
  estimatedDeliveryTime: json['estimatedDeliveryTime'] as num?,
  deliveredAt: json['deliveredAt'] as String?,
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  user: json['user'] == null
      ? null
      : UserModel.fromJson(json['user'] as Map<String, dynamic>),
  branch: json['branch'] == null
      ? null
      : BranchModel.fromJson(json['branch'] as Map<String, dynamic>),
  userAddress: json['userAddress'] == null
      ? null
      : AddressModel.fromJson(json['userAddress'] as Map<String, dynamic>),
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => OrderProductModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  delivery: json['delivery'] == null
      ? null
      : OrderDeliveryModel.fromJson(json['delivery'] as Map<String, dynamic>),
  statusGroup: $enumDecodeNullable(
    _$OrderStatusGroupEnumMap,
    json['statusGroup'],
  ),
  isRated: json['isRated'] as bool?,
);

Map<String, dynamic> _$OrderModelToJson(OrderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'userAddressId': instance.userAddressId,
      'totalAmount': instance.totalAmount,
      'totalAmountWithDeliveryFee': instance.totalAmountWithDeliveryFee,
      'deliveryFee': instance.deliveryFee,
      'discount': instance.discount,
      'couponId': instance.couponId,
      'status': _$OrderStatusEnumMap[instance.status],
      'branchId': instance.branchId,
      'isPickup': instance.isPickup,
      'pickupTime': instance.pickupTime,
      'suggestedBranchId': instance.suggestedBranchId,
      'estimatedDeliveryTime': instance.estimatedDeliveryTime,
      'deliveredAt': instance.deliveredAt,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'user': instance.user,
      'branch': instance.branch,
      'userAddress': instance.userAddress,
      'items': instance.items,
      'delivery': instance.delivery,
      'statusGroup': _$OrderStatusGroupEnumMap[instance.statusGroup],
      'isRated': instance.isRated,
    };

const _$OrderStatusEnumMap = {
  OrderStatus.pendingFromCashier: 'PendingFromCashier',
  OrderStatus.pendingFromCustomerCare: 'PendingFromCustomerCare',
  OrderStatus.rejected: 'Rejected',
  OrderStatus.approved: 'Approved',
  OrderStatus.inKitchen: 'InKitchen',
  OrderStatus.outForDelivery: 'OutForDelivery',
  OrderStatus.delivered: 'Delivered',
  OrderStatus.readyToPickUp: 'ReadyToPickUp',
};

const _$OrderStatusGroupEnumMap = {
  OrderStatusGroup.all: 'all',
  OrderStatusGroup.current: 'current',
  OrderStatusGroup.done: 'completed',
  OrderStatusGroup.canceled: 'canceled',
};

OrderProductModel _$OrderProductModelFromJson(Map<String, dynamic> json) =>
    OrderProductModel(
      id: (json['id'] as num?)?.toInt(),
      orderId: (json['orderId'] as num?)?.toInt(),
      productId: (json['productId'] as num?)?.toInt(),
      branchId: (json['branchId'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toInt(),
      price: json['price'] as num?,
      selectedOptions: (json['selectedOptions'] as List<dynamic>?)
          ?.map(
            (e) => OrderProductOptionModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      product: json['product'] == null
          ? null
          : ProductModel.fromJson(json['product'] as Map<String, dynamic>),
      productImageUrl: json['productImageUrl'] as String?,
    );

Map<String, dynamic> _$OrderProductModelToJson(OrderProductModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderId': instance.orderId,
      'productId': instance.productId,
      'branchId': instance.branchId,
      'quantity': instance.quantity,
      'price': instance.price,
      'selectedOptions': instance.selectedOptions,
      'product': instance.product,
      'productImageUrl': instance.productImageUrl,
    };

OrderProductOptionModel _$OrderProductOptionModelFromJson(
  Map<String, dynamic> json,
) => OrderProductOptionModel(
  choiceId: (json['choiceId'] as num?)?.toInt(),
  optionId: (json['optionId'] as num?)?.toInt(),
  choiceName: json['choiceName'] as String?,
  optionName: json['optionName'] as String?,
  priceModifier: json['priceModifier'] as num?,
);

Map<String, dynamic> _$OrderProductOptionModelToJson(
  OrderProductOptionModel instance,
) => <String, dynamic>{
  'choiceId': instance.choiceId,
  'optionId': instance.optionId,
  'choiceName': instance.choiceName,
  'optionName': instance.optionName,
  'priceModifier': instance.priceModifier,
};

OrderDeliveryModel _$OrderDeliveryModelFromJson(Map<String, dynamic> json) =>
    OrderDeliveryModel(
      id: (json['id'] as num?)?.toInt(),
      orderId: (json['orderId'] as num?)?.toInt(),
      deliveryBoyId: json['deliveryBoyId'] as String?,
      status: $enumDecodeNullable(_$DeliveryStatusEnumMap, json['status']),
      assignedAt: json['assignedAt'] as String?,
      completedAt: json['completedAt'] as String?,
      deliveryBoyUser: json['deliveryBoyUser'] == null
          ? null
          : DeliveryUserModel.fromJson(
              json['deliveryBoyUser'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$OrderDeliveryModelToJson(OrderDeliveryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderId': instance.orderId,
      'deliveryBoyId': instance.deliveryBoyId,
      'status': _$DeliveryStatusEnumMap[instance.status],
      'assignedAt': instance.assignedAt,
      'completedAt': instance.completedAt,
      'deliveryBoyUser': instance.deliveryBoyUser,
    };

const _$DeliveryStatusEnumMap = {
  DeliveryStatus.pending: 'Pending',
  DeliveryStatus.accepted: 'OutForDelivery',
  DeliveryStatus.rejected: 'Cancelled',
  DeliveryStatus.done: 'Delivered',
};

DeliveryUserModel _$DeliveryUserModelFromJson(Map<String, dynamic> json) =>
    DeliveryUserModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      countryCode: json['countryCode'] as String?,
    );

Map<String, dynamic> _$DeliveryUserModelToJson(DeliveryUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'countryCode': instance.countryCode,
      'phoneNumber': instance.phoneNumber,
    };
