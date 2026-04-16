import 'package:dajajati/features/shared/controllers/language_controller.dart';
import 'package:get/get.dart';

class ProfileLanguageController extends GetxController {
  final _langController = Get.find<LanguageController>();

  final RxString _langValue = ''.obs;

  String get langValue => _langValue.value;

  set langValue(String value) => _langValue.value = value;

  void onChangeLang(String? value) {
    langValue = value!;
  }

  void onTapConfirm() async {
    Get.back();
    await _langController.setLanguage(langValue);
  }

  @override
  void onInit() {
    langValue = _langController.lang.value;
    super.onInit();
  }
}
