import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/profile/controllers/get_help_controller.dart';
import 'package:dajajati/features/profile/ui/widgets/get_help_widgets/contact_support_list.dart';
import 'package:dajajati/features/profile/ui/widgets/get_help_widgets/faq_list.dart';
import 'package:dajajati/features/profile/ui/widgets/get_help_widgets/get_help_tab_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GetHelpPage extends GetView<GetHelpController> {
  const GetHelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.getHelp.tr),
      body: Column(
        children: [
          const GetHelpTabWidget(),
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              children: const [FaqList(), ContactSupportList()],
            ),
          ),
        ],
      ),
    );
  }
}
