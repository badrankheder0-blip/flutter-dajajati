import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum OrderStatusGroup {
  @JsonValue('all')
  all,
  @JsonValue('current')
  current,
  @JsonValue('completed')
  done,
  @JsonValue('canceled')
  canceled,
}

extension OrderStatusGroupExtension on OrderStatusGroup {
  String get nameFromState {
    switch (this) {
      case OrderStatusGroup.all:
        return '';
      case OrderStatusGroup.current:
        return AppStrings.currentOrder1;
      case OrderStatusGroup.done:
        return AppStrings.doneOrder;
      case OrderStatusGroup.canceled:
        return AppStrings.cancelledOrder;
    }
  }
}
