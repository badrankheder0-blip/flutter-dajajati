import 'package:dajajati/features/profile/controllers/delete_account_controller.dart';
import 'package:get/get.dart';

class DeleteAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DeleteAccountController());
  }
}
