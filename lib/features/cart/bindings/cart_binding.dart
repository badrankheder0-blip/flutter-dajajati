import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:dajajati/features/cart/controllers/cart_upsell_controller.dart';
import 'package:get/get.dart';

class CartBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CartController());
    Get.lazyPut(() => CartUpsellController(), fenix: true);
  }
}
