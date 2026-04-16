import 'package:dajajati/features/profile/controllers/my_codes_controller.dart';
import 'package:get/get.dart';

class MyCodesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyCodesController());
  }
}
