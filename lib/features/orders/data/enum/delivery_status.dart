
import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum DeliveryStatus {
  @JsonValue('Pending')
  pending,
  @JsonValue('OutForDelivery')
  accepted,
  @JsonValue('Cancelled')
  rejected,
  @JsonValue('Delivered')
  done,
}