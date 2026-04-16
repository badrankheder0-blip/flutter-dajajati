import 'package:dajajati/features/home/controllers/branch_controller.dart';
import 'package:get/get.dart';

class BranchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BranchController());
  }
}
