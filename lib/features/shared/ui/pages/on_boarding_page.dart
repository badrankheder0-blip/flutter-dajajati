import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/shared/controllers/on_boarding_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingPage extends GetView<OnBoardingController> {
  const OnBoardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                itemBuilder: (context, index) => Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    if (index == 2)
                      SizedBox(
                        width: 280,
                        child: Image.asset(UiAssets.onBoarding(index + 1)),
                      )
                    else
                      AppIcon(icon: UiAssets.onBoarding(index + 1)),
                    Column(
                      spacing: 12,
                      children: [
                        Text(
                          AppStrings.onBoardingTitle(index + 1).tr,
                          textAlign: .center,
                          style: Get.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: FontSize.s22,
                          ),
                        ),
                        Text(
                          AppStrings.onBoardingDescription(index + 1).tr,
                          textAlign: TextAlign.center,
                          style: Get.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: FontSize.s18,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                itemCount: 3,
                onPageChanged: controller.onPageChanged,
              ),
            ),
            Obx(
              () => Column(
                children: [
                  AnimatedSmoothIndicator(
                    activeIndex: controller.currentIndex,
                    count: 3,
                    effect: ExpandingDotsEffect(
                      dotHeight: 10,
                      dotWidth: 10,
                      activeDotColor: Get.theme.colorScheme.primary,
                      dotColor: Get.theme.colorScheme.primary.withAlpha(81),
                    ),
                  ),
                  32.verticalSpace,
                  if (controller.currentIndex != 2) ...[
                    ElevatedButton(
                      onPressed: controller.onTapNext,
                      child: Text(AppStrings.followUp.tr),
                    ),
                    22.verticalSpace,
                    TextButton(
                      onPressed: controller.onTapSkip,
                      child: Text(AppStrings.generalSkip.tr),
                    ),
                  ] else ...[
                    ElevatedButton(
                      onPressed: controller.onTapSkip,
                      child: Text(AppStrings.login.tr),
                    ),
                    18.verticalSpace,
                    OutlinedButton(
                      onPressed: controller.onTapSkipToRegister,
                      child: Text(AppStrings.createAccount.tr),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
