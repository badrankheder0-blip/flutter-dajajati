import 'package:dajajati/features/home/bindings/home_binding.dart';
import 'package:dajajati/features/main/controllers/main_controller.dart';
import 'package:dajajati/features/offers/bindings/offers_binding.dart';
import 'package:dajajati/features/orders/bindings/my_orders_binding.dart';
import 'package:dajajati/features/profile/bindings/profile_binding.dart';
import 'package:dajajati/features/search/bindings/search_binding.dart';
import 'package:get/get.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainController());
    HomeBinding().dependencies();
    SearchBinding().dependencies();
    OffersBinding().dependencies();
    MyOrdersBinding().dependencies();
    ProfileBinding().dependencies();
  }
}
