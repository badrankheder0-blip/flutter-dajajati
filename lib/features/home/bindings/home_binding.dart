import 'package:dajajati/features/home/controllers/home_controller.dart';
import 'package:dajajati/features/home/controllers/order_process_controller.dart';
import 'package:get/get.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => OrderProcessController(), fenix: true);
  }
}
