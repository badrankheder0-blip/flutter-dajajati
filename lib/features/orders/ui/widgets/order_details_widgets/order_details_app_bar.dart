import 'package:dajajati/features/orders/controllers/order_details_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderDetailsAppBar extends GetView<OrderDetailsController>
    implements PreferredSizeWidget {
  const OrderDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GeneralAppBar(
        title: controller.order.id != 0 ? '#${controller.order.id}' : '',
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
