import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/home/ui/widgets/dajajatech_widgets/ai_chat_list.dart';
import 'package:dajajati/features/home/ui/widgets/dajajatech_widgets/ai_filed_widget.dart';
import 'package:dajajati/features/home/ui/widgets/dajajatech_widgets/ai_initial_page.dart';
import 'package:dajajati/features/home/ui/widgets/dajajatech_widgets/ai_rating_dialog.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/home/controllers/dajajatech_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DajajatechPage extends GetView<DajajatechController> {
  const DajajatechPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: controller.profileController.profile.aiRating,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await popFun();
      },
      child: Scaffold(
        appBar: GeneralAppBar(
          title: AppStrings.dajajatiAi.tr,
          onTapBack: () async => await popFun(),
        ),
        body: Obx(
          () => controller.loadingConversationMessage
              ? const Center(child: CupertinoActivityIndicator())
              : controller.messagesError != null
              ? ApiErrorWidget(type: controller.messagesError!)
              : controller.messages.isNotEmpty
              ? const AiChatList()
              : const AiInitialPage(),
        ),
        bottomSheet: const AiFiledWidget(),
      ),
    );
  }

  Future<void> popFun() async {
    if (!controller.profileController.profile.aiRating &&
        controller.conversation.isNotEmpty) {
      final result = await Get.dialog(
        const AiRatingDialog(),
        barrierDismissible: false,
      );
      if (result != null) {
        Get.back();
      }
    } else {
      Get.back();
    }
  }
}
