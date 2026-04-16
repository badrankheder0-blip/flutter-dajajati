import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/orders/controllers/order_details_controller.dart';
import 'package:dajajati/features/orders/data/enum/order_status.dart';
import 'package:dajajati/features/orders/data/enum/order_status_group.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'finish_order_dialog.dart';

class OrderDetailsButtonsWidget extends GetView<OrderDetailsController> {
  const OrderDetailsButtonsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.loadingOrder
          ? const SizedBox.shrink()
          : controller.orderError != null
          ? const SizedBox.shrink()
          : SafeArea(
            child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 21,
                ).add(const EdgeInsetsGeometry.only(bottom: 34)),
                child: getButtonsFromState(),
              ),
          ),
    );
  }

  Widget currentButtons() {
    return Row(
      spacing: 10,
      children: [
        if (controller.order.delivery.id != 0)
          Expanded(
            child: ElevatedButton(
              onPressed: () => Get.toNamed(
                AppRoutes.trackOrderRoute,
                arguments: controller.order.id,
              ),
              child: Text(AppStrings.trackOrder.tr),
            ),
          ),
        if (controller.order.status == OrderStatus.pendingFromCashier ||
            controller.order.status == OrderStatus.pendingFromCustomerCare)
          Expanded(
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: const WidgetStatePropertyAll(
                  Colors.transparent,
                ),
                foregroundColor: WidgetStatePropertyAll(
                  Get.theme.colorScheme.onSurface.withAlpha(100),
                ),
              ),
              onPressed: () => Get.toNamed(
                AppRoutes.cancelOrderRoute,
                arguments: controller.order.id,
              ),
              child: Text(AppStrings.cancelOrder.tr, textAlign: .center),
            ),
          ),
      ],
    );
  }

  Widget doneButtons() {
    return Column(
      mainAxisSize: .min,
      spacing: 10,
      children: [
        Obx(
          () => ElevatedButton(
            onPressed: controller.reOrder,
            child: controller.loadingReorder
                ? const CupertinoActivityIndicator()
                : Text(AppStrings.reOrder.tr),
          ),
        ),
        if (!controller.order.isRated && getDate() >= 30)
          ElevatedButton(
            style: ButtonStyle(
              backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
              foregroundColor: WidgetStatePropertyAll(
                Get.theme.colorScheme.onSurface.withAlpha(100),
              ),
            ),
            onPressed: () => Get.dialog(const FinishOrderDialog()),
            child: Text(AppStrings.rateOrder.tr),
          ),
      ],
    );
  }

  int getDate() {
    return DateTime.now()
        .difference(DateTime.parse(controller.order.createdAt).toLocal())
        .inMinutes;
  }

  Widget canceledButton() {
    return ElevatedButton(
      onPressed: null,
      style: ButtonStyle(
        foregroundColor: WidgetStatePropertyAll(Get.theme.disabledColor),
        backgroundColor: WidgetStatePropertyAll(
          Get.theme.inputDecorationTheme.fillColor,
        ),
      ),
      child: Text(AppStrings.theOrderIsCancelled.tr),
    );
  }

  Widget getButtonsFromState() {
    switch (controller.order.statusGroup) {
      case OrderStatusGroup.all:
        return currentButtons();
      case OrderStatusGroup.current:
        return currentButtons();
      case OrderStatusGroup.done:
        return doneButtons();
      case OrderStatusGroup.canceled:
        return canceledButton();
    }
  }
}
