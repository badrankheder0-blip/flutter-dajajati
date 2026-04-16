import 'package:dajajati/features/orders/controllers/cancel_order_controller.dart';
import 'package:get/get.dart';

class CancelOrderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CancelOrderController());
  }
}
