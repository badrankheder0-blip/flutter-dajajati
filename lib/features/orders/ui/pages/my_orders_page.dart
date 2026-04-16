import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/main/controllers/main_controller.dart';
import 'package:dajajati/features/orders/ui/widgets/my_orders_widgets/my_orders_list.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/orders/controllers/my_orders_controller.dart';
import 'package:dajajati/features/orders/ui/widgets/my_orders_widgets/my_orders_filter_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyOrdersPage extends GetView<MyOrdersController> {
  const MyOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(
        title: AppStrings.myOrders.tr,
        onTapBack: () => Get.find<MainController>().setIndex(0),
      ),
      body: const Column(children: [MyOrdersFilterList(), MyOrdersList()]),
    );
  }
}
