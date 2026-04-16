import 'package:dajajati/features/profile/controllers/profile_language_controller.dart';
import 'package:get/get.dart';

class ProfileLanguageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileLanguageController());
  }
}
