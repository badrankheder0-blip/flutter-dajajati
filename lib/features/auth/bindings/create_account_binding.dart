import 'package:dajajati/features/auth/controllers/create_account_controller.dart';
import 'package:get/instance_manager.dart';

class CreateAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CreateAccountController());
  }
}
