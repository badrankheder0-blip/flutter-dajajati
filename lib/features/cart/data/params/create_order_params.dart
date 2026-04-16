import 'package:json_annotation/json_annotation.dart';

part 'create_order_params.g.dart';

@JsonSerializable(includeIfNull: false)
class CreateOrderParams {
  final String userId;
  final String cartId;
  final int? couponId;
  final int? discount;
  final int? branchId;
  final int? addressId;
  final bool isPickup;
  final String? pickupTime;

  CreateOrderParams({
    required this.userId,
    required this.cartId,
    this.couponId,
    this.discount,
    this.branchId,
    this.addressId,
    required this.isPickup,
    this.pickupTime,
  });

  factory CreateOrderParams.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderParamsFromJson(json);

  Map<String, dynamic> toJson() => _$CreateOrderParamsToJson(this);
}

@JsonSerializable()
class CreateOrderItemsParams {
  final int productId;
  final int quantity;
  final List<CreateOrderSelectedOptionsParams> selectedOptions;

  CreateOrderItemsParams({
    required this.productId,
    required this.quantity,
    required this.selectedOptions,
  });

  factory CreateOrderItemsParams.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderItemsParamsFromJson(json);

  Map<String, dynamic> toJson() => _$CreateOrderItemsParamsToJson(this);
}

@JsonSerializable()
class CreateOrderSelectedOptionsParams {
  final int optionId;
  final List<int> choiceIds;

  CreateOrderSelectedOptionsParams({
    required this.optionId,
    required this.choiceIds,
  });

  factory CreateOrderSelectedOptionsParams.fromJson(
    Map<String, dynamic> json,
  ) => _$CreateOrderSelectedOptionsParamsFromJson(json);

  Map<String, dynamic> toJson() =>
      _$CreateOrderSelectedOptionsParamsToJson(this);
}
