import 'package:dajajati/features/orders/controllers/branch_location_controller.dart';
import 'package:get/get.dart';

class BranchLocationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BranchLocationController());
  }
}
