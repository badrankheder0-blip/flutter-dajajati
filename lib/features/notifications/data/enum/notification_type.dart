import 'package:json_annotation/json_annotation.dart';

@JsonEnum()
enum NotificationType {
  product,
  order,
  offer,
  @JsonValue('app_icon')
  appIcon,
  other,
}
