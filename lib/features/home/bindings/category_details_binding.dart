import 'package:dajajati/features/home/controllers/category_details_controller.dart';
import 'package:get/get.dart';

class CategoryDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CategoryDetailsController());
  }
}
