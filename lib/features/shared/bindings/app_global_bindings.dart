import 'package:dajajati/features/address/bindings/my_address_binding.dart';
import 'package:dajajati/features/auth/controllers/auth_controller.dart';
import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:dajajati/features/shared/controllers/shared_controller.dart';
import 'package:get/get.dart';

import '../controllers/language_controller.dart';
import '../controllers/theme_controller.dart';

class AppGlobalBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(LanguageController(), permanent: true);
    Get.put(ThemeController(), permanent: true);
    Get.put(SharedController(), permanent: true);
    Get.put(AuthController(), permanent: true);
    Get.put( CartController());
    MyAddressBinding().dependencies();
  }
}
