import 'package:dajajati/app/core/services/shared_prefs_service.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OnBoardingController extends GetxController {
  final _sharedPref = Get.find<SharedPrefsService>();
  final pageController = PageController(viewportFraction: 1);
  final RxInt _currentIndex = 0.obs;

  int get currentIndex => _currentIndex.value;

  void onPageChanged(int index) {
    _currentIndex.value = index;
  }

  Future<void> onTapNext() async {
    if (currentIndex < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.linear,
      );
    } else {
      await _sharedPref.setCurrentSkipBoardingValue(true);
      Get.offAllNamed(AppRoutes.loginRoute);
    }
  }

  void onTapSkip() async {
    await _sharedPref.setCurrentSkipBoardingValue(true);
    Get.offAllNamed(AppRoutes.loginRoute);
  }

  void onTapSkipToRegister() async {
    await _sharedPref.setCurrentSkipBoardingValue(true);
    Get.offAllNamed(AppRoutes.createAccountRoute);
  }

  @override
  void onClose() {
    pageController.dispose();
    _currentIndex.close();
    super.onClose();
  }
}
