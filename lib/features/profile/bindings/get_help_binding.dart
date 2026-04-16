import 'package:dajajati/features/profile/controllers/get_help_controller.dart';
import 'package:get/get.dart';

class GetHelpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GetHelpController());
  }
}
