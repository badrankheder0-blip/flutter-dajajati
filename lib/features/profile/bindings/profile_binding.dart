import 'package:dajajati/features/profile/controllers/edit_profile_controller.dart';
import 'package:dajajati/features/profile/controllers/profile_controller.dart';
import 'package:get/get.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileController());
    Get.lazyPut(() => EditProfileController(), fenix: true);
  }
}
