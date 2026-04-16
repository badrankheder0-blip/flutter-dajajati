import 'package:dajajati/features/offers/controllers/offers_controller.dart';
import 'package:get/get.dart';

class OffersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OffersController());
  }
}
