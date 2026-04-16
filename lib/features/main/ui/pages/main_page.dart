import 'package:bot_toast/bot_toast.dart';
import 'package:dajajati/features/main/controllers/main_controller.dart';
import 'package:dajajati/features/main/ui/widgets/bottom_nav_bar_widget.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class MainPage extends GetView<MainController> {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        handleBackNav();
        controller.backCount.value += 1;
        await Future.delayed(const Duration(seconds: 2));
        controller.backCount.value = 1;
      },
      child: Obx(
        () => Scaffold(
          body: controller.pages[controller.index.value],
          bottomNavigationBar: AnimatedBottomNav(
            items: controller.items,
            controller: controller,
          ),
        ),
      ),
    );
  }

  void handleBackNav() {
    if (controller.index.value > 0) {
      controller.setIndex(0);
      return;
    }
    if (controller.backCount.value < 2) {
      BotToast.showText(
        text: 'Press back again to exit',
        contentColor: Get.theme.colorScheme.secondary,
        duration: const Duration(seconds: 2),
        textStyle: Get.textTheme.labelSmall!.copyWith(
          fontWeight: .w500,
          fontSize: FontSize.s14,
          color: Get.theme.colorScheme.onPrimary,
        ),
      );
      return;
    }
    SystemNavigator.pop();
  }
}
