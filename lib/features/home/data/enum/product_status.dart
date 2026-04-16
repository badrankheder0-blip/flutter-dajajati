import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum ProductStatus {
  @JsonValue('ACTIVE')
  active,
  @JsonValue('INACTIVE')
  inActive,
}
