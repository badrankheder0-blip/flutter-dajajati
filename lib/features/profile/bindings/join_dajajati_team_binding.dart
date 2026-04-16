import 'package:dajajati/features/profile/controllers/join_dajajati_team_controller.dart';
import 'package:get/get.dart';

class JoinDajajatiTeamBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => JoinDajajatiTeamController());
  }
}
