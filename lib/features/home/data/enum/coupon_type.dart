import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum CouponType {
  @JsonValue('ORDER_SUBTOTAL')
  orderSubtotal,
  @JsonValue('DELIVERY_FEE')
  deliveryFee,
}
