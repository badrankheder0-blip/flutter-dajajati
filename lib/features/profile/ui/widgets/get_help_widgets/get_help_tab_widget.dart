import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/profile/controllers/get_help_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GetHelpTabWidget extends GetView<GetHelpController> {
  const GetHelpTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: TabBar(
        controller: controller.tabController,
        tabs: [
          Tab(text: AppStrings.frequentlyAskedQuestions.tr),
          Tab(text: AppStrings.contactSupport.tr),
        ],
      ),
    );
  }
}
