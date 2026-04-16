import 'package:dajajati/features/address/controllers/my_address_controller.dart';
import 'package:get/get.dart';

class MyAddressBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MyAddressController(), permanent: true);
  }
}
