import 'package:dajajati/features/home/controllers/best_seller_controller.dart';
import 'package:get/get.dart';

class BestSellerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BestSellerController());
  }
}
