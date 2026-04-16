import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum ProductAvailability {
  @JsonValue('all_branches')
  allBranches,
  @JsonValue('specific_branches')
  specificBranches,
}
