import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/profile/controllers/my_codes_controller.dart';
import 'package:dajajati/features/profile/ui/widgets/my_codes_widgets/codes_list.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyCodesPage extends GetView<MyCodesController> {
  const MyCodesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.myCodes.tr),
      body: const CodesList(),
    );
  }
}
