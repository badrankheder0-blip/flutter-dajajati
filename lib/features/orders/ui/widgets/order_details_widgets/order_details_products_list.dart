import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/orders/controllers/order_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'order_details_product_widget.dart';

class OrderDetailsProductsList extends GetView<OrderDetailsController> {
  const OrderDetailsProductsList({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemBuilder: (context, index) => OrderDetailsProductWidget(
        item: controller.order.items[index],
        isFirst: index == 0,
      ),
      separatorBuilder: (context, index) => 9.verticalSpace,
      itemCount: controller.order.items.length,
    );
  }
}
