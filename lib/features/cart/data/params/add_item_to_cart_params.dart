import 'package:json_annotation/json_annotation.dart';

part 'add_item_to_cart_params.g.dart';

@JsonSerializable()
class AddItemToCartParams {
  final List<CartItemParams>? items;

  AddItemToCartParams({
    this.items,
  });

  factory AddItemToCartParams.fromJson(Map<String, dynamic> json) =>
      _$AddItemToCartParamsFromJson(json);
  Map<String, dynamic> toJson() => _$AddItemToCartParamsToJson(this);
}

@JsonSerializable(includeIfNull: false)
class CartItemParams {
  final int? productId;
  final int? quantity;
  final OfferContextParams? offerContext;
  final List<SelectedOptionParams>? selectedOptions;

  CartItemParams({
    this.productId,
    this.quantity,
    this.offerContext,
    this.selectedOptions,
  });

  factory CartItemParams.fromJson(Map<String, dynamic> json) =>
      _$CartItemParamsFromJson(json);
  Map<String, dynamic> toJson() => _$CartItemParamsToJson(this);
}

@JsonSerializable(includeIfNull: false)
class OfferContextParams {
  final int? offerId;

  OfferContextParams({this.offerId});

  factory OfferContextParams.fromJson(Map<String, dynamic> json) =>
      _$OfferContextParamsFromJson(json);
  Map<String, dynamic> toJson() => _$OfferContextParamsToJson(this);
}

@JsonSerializable(includeIfNull: false)
class SelectedOptionParams {
  final int? optionId;
  final List<int>? choiceIds;

  SelectedOptionParams({this.optionId, this.choiceIds});

  factory SelectedOptionParams.fromJson(Map<String, dynamic> json) =>
      _$SelectedOptionParamsFromJson(json);
  Map<String, dynamic> toJson() => _$SelectedOptionParamsToJson(this);
}
