import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum BranchStatus {
  @JsonValue('Closed')
  closed,
  @JsonValue('Open')
  open,
  @JsonValue('MediumPressure')
  mediumPressure,
  @JsonValue('HighPressure')
  highPressure,
  @JsonValue('Ready')
  ready,
}
