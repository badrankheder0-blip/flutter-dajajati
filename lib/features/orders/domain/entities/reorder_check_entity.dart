import 'package:dajajati/features/orders/data/enum/reorder_check_reason.dart';

class ReorderCheckEntity {
  final List<UnavailableItemsEntity> unavailableItems;
  final String message;

  ReorderCheckEntity({required this.unavailableItems, required this.message});
}

class UnavailableItemsEntity {
  final int id;
  final ReorderCheckReason reason;
  final String productName;
  final String productImageUrl;

  UnavailableItemsEntity({
    required this.id,
    required this.reason,
    required this.productName,
    required this.productImageUrl,
  });
}
