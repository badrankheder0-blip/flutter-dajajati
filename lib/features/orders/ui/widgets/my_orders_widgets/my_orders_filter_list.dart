import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/orders/controllers/my_orders_controller.dart';
import 'package:dajajati/features/orders/data/enum/order_status_group.dart';
import 'package:dajajati/ui/configs.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyOrdersFilterList extends GetView<MyOrdersController> {
  const MyOrdersFilterList({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const .symmetric(horizontal: 15),
      child: Directionality(
        textDirection: Configs.isArabic ? .ltr : .rtl,
        child: Obx(
          () => Row(
            spacing: 0,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ChoiceChip(
                label: Text(AppStrings.cancelledOrders.tr),
                onSelected: (bool value) {
                  controller.onOrderStateSelected(OrderStatusGroup.canceled);
                },
                selected: controller.orderState == OrderStatusGroup.canceled,
              ),
              ChoiceChip(
                label: Text(AppStrings.deliveredOrders.tr),
                onSelected: (bool value) {
                  controller.onOrderStateSelected(OrderStatusGroup.done);
                },
                selected: controller.orderState == OrderStatusGroup.done,
              ),
              ChoiceChip(
                label: Text(AppStrings.currentOrder.tr),
                onSelected: (bool value) {
                  controller.onOrderStateSelected(OrderStatusGroup.current);
                },
                selected: controller.orderState == OrderStatusGroup.current,
              ),
              ChoiceChip(
                label: Text(AppStrings.all.tr),
                onSelected: (bool value) {
                  controller.onOrderStateSelected(OrderStatusGroup.all);
                },
                selected: controller.orderState == OrderStatusGroup.all,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
