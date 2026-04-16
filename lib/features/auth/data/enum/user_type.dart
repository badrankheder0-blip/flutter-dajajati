import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum UserType {
  @JsonValue('CUSTOMER')
  customer,
  @JsonValue('CUSTOMER_VIP')
  customerVIP,
  @JsonValue('DRIVER')
  driver,
}
