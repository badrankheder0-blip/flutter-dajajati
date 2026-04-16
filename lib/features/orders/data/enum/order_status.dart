import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum OrderStatus {
  @JsonValue('PendingFromCashier')
  pendingFromCashier,
  @JsonValue('PendingFromCustomerCare')
  pendingFromCustomerCare,
  @JsonValue('Rejected')
  rejected,
  @JsonValue('Approved')
  approved,
  @JsonValue('InKitchen')
  inKitchen,
  @JsonValue('OutForDelivery')
  outForDelivery,
  @JsonValue('Delivered')
  delivered,
  @JsonValue('ReadyToPickUp')
  readyToPickUp
}

extension OrderStatusExtension on OrderStatus {
  int get trackingIndex {
    switch (this) {
      case OrderStatus.pendingFromCashier:
        return 0;
      case OrderStatus.pendingFromCustomerCare:
        return 0;
      case OrderStatus.rejected:
        return 0;
      case OrderStatus.approved:
        return 1;
      case OrderStatus.inKitchen:
        return 1;
      case OrderStatus.outForDelivery:
        return 2;
      case OrderStatus.delivered:
        return 3;
      case OrderStatus.readyToPickUp:
        return 2;
    }
  }

  int get getProgress {
    switch (this) {
      case OrderStatus.pendingFromCashier:
        return 50;
      case OrderStatus.pendingFromCustomerCare:
        return 25;
      case OrderStatus.rejected:
        return 0;
      case OrderStatus.approved:
        return 50;
      case OrderStatus.inKitchen:
        return 50;
      case OrderStatus.outForDelivery:
        return 75;
      case OrderStatus.delivered:
        return 100;
      case OrderStatus.readyToPickUp:
        return 75;
    }
  }
}
