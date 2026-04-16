import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum CouponStatus {
  @JsonValue('Eligible')
  eligible,
  @JsonValue('NotEligible')
  notEligible,
  @JsonValue('Active')
  active,
  @JsonValue('NotActive')
  notActive,
}
