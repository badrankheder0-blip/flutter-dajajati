import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum GenderType {
  @JsonValue('MALE')
  male,
  @JsonValue('FEMALE')
  female,
}
