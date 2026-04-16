import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum ReorderCheckReason {
  @JsonValue('out_of_stock')
  outOfStock,
  @JsonValue('product_not_found')
  productNotFound,
  @JsonValue('not_available_at_branch')
  notAvailableAtBranch,
}
