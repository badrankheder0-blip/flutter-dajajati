import 'package:dajajati/features/orders/controllers/rate_order_controller.dart';
import 'package:get/get.dart';

class RateOrderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RateOrderController());
  }
}
