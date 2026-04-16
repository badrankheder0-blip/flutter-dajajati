import 'package:dajajati/features/home/controllers/ai_rating_controller.dart';
import 'package:dajajati/features/home/controllers/dajajatech_controller.dart';
import 'package:get/get.dart';

class DajajatechBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DajajatechController());
    Get.lazyPut(() => AiRatingController(), fenix: true);
  }
}
