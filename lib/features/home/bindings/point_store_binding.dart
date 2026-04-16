import 'package:dajajati/features/home/controllers/point_store_controller.dart';
import 'package:get/get.dart';

class PointStoreBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PointStoreController());
  }
}
