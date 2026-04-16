import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/cart/controllers/checkout_controller.dart';
import 'package:dajajati/features/orders/ui/widgets/order_details_widgets/order_details_bill_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'checkout_header_container.dart';

class CheckoutBillWidget extends GetView<CheckoutController> {
  const CheckoutBillWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CheckoutHeaderContainer(title: AppStrings.finalInvoice.tr),
        30.verticalSpace,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Obx(
            () => OrderDetailsBillWidget(
              total: controller.cartController.getTotal(),
              finalTotal: controller.calculateFinalTotal(),
              discount: num.parse(controller.couponValue.toString()),
              deliveryCost: controller.deliveryCost.deliveryFee,
            ),
          ),
        ),
        30.verticalSpace,
      ],
    );
  }
}
