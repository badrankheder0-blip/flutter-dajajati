import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/orders/controllers/cancel_order_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'cancel_order_reason_item.dart';

class CancelOrderReasonsList extends GetView<CancelOrderController> {
  const CancelOrderReasonsList({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const .symmetric(vertical: 16),
      sliver: SliverList.separated(
        itemBuilder: (context, index) {
          return CancelOrderReasonItem(
            item: controller.reasons[index],
            onChanged: controller.onChangeSelectedReason,
          );
        },
        separatorBuilder: (context, index) => 12.verticalSpace,
        itemCount: controller.reasons.length,
      ),
    );
  }
}
