import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/profile/controllers/my_codes_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'code_item.dart';

class CodesList extends GetView<MyCodesController> {
  const CodesList({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: RefreshIndicator(
        onRefresh: controller.getMyCodes,
        child: Obx(
          () => CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              if (controller.loadingCodes)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: LoopingVideo(path: UiAssets.loading)),
                )
              else if (controller.errorCodes != null)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: ApiErrorWidget(type: controller.errorCodes!),
                )
              else
                controller.myCodes.isEmpty
                    ? SliverFillRemaining(
                        child: Center(
                          child: Text(
                            AppStrings.youDontHaveAnyPromoCodesYet.tr,
                            style: Get.textTheme.titleSmall?.copyWith(
                              fontWeight: .w500,
                              fontSize: FontSize.s16,
                            ),
                          ),
                        ),
                      )
                    : SliverList.separated(
                        itemBuilder: (context, index) =>
                            CodeItem(item: controller.myCodes[index]),
                        separatorBuilder: (context, index) => 21.verticalSpace,
                        itemCount: controller.myCodes.length,
                      ),
            ],
          ),
        ),
      ),
    );
  }
}
