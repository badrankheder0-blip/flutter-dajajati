import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/ai_rating_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rate/rate.dart';

class AiRatingDialog extends GetView<AiRatingController> {
  const AiRatingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Dialog(
        child: Column(
          mainAxisSize: .min,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Get.back(result: false),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Text(
                    AppStrings.rateYourExperienceWithDajajatiSmartChat.tr,
                    textAlign: .center,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontSize: FontSize.s18,
                      fontWeight: .w700,
                    ),
                  ),
                  16.verticalSpace,
                  Rate(
                    allowHalf: false,
                    allowClear: true,
                    initialValue: 3,
                    readOnly: false,
                    iconBuilder: (value, index) {
                      return AppIcon(
                        icon: value > index
                            ? UiAssets.starColored
                            : UiAssets.star,
                      );
                    },
                    onChange: (value) {
                      controller.rate = value;
                    },
                  ),
                  23.verticalSpace,
                  TextFormField(
                    minLines: 3,
                    maxLines: 3,
                    controller: controller.commentController,
                    decoration: InputDecoration(
                      hintText: AppStrings
                          .pleaseLetUsKnowIfYouHaveAnyAdditionalComments
                          .tr,
                    ),
                  ),
                  29.verticalSpace,
                  Obx(
                    () => ElevatedButton(
                      onPressed: controller.rateAi,
                      child: controller.loading
                          ? const CupertinoActivityIndicator()
                          : Text(AppStrings.rate.tr),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
