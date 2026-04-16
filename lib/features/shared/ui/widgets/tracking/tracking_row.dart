import 'package:dajajati/features/orders/data/enum/order_status.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'tracking_circle_item.dart';

class TrackingRow extends StatelessWidget {
  final int index;
  final bool isPickup;
  final OrderStatus status;

  const TrackingRow({
    super.key,
    this.index = 0,
    this.isPickup = false,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TrackingCircleItem(
          icon: UiAssets.shop,
          isDone: status.trackingIndex >= 0,
        ),
        Expanded(
          child: Divider(
            height: 0,
            color: status.trackingIndex >= 0
                ? Get.theme.colorScheme.primaryContainer
                : null,
          ),
        ),
        TrackingCircleItem(
          icon: UiAssets.box,
          isDone: status.trackingIndex >= 1,
        ),
        Expanded(
          child: Divider(
            height: 0,
            color: status.trackingIndex >= 1
                ? Get.theme.colorScheme.primaryContainer
                : null,
          ),
        ),
        TrackingCircleItem(
          icon: isPickup ? UiAssets.boxCheck : UiAssets.scooter,
          isDone: status.trackingIndex >= 2,
        ),
        Expanded(
          child: Divider(
            height: 0,
            color: status.trackingIndex >= 2
                ? Get.theme.colorScheme.primaryContainer
                : null,
          ),
        ),
        TrackingCircleItem(
          icon: UiAssets.checkCircle,
          isDone: status.trackingIndex == 3,
        ),
      ],
    );
  }
}
