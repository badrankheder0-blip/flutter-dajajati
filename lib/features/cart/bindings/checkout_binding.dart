import 'package:dajajati/features/cart/controllers/change_address_controller.dart';
import 'package:dajajati/features/cart/controllers/checkout_controller.dart';
import 'package:get/get.dart';

class CheckoutBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CheckoutController());
    Get.lazyPut(() => ChangeAddressController(), fenix: true);
  }
}
