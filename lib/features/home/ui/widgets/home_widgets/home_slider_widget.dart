import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/home_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_image.dart';
import 'package:dajajati/features/shared/ui/widgets/loading/custom_shimmer.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeSliderWidget extends GetView<HomeController> {
  const HomeSliderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.loadingSlider
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AspectRatio(
                aspectRatio: 327 / 144,
                child: CustomShimmer.rectangle(radius: 12),
              ),
            )
          : controller.errorSlider != null
          ? SizedBox(
              height: 200,
              child: Center(
                child: Column(
                  spacing: 20,
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      controller.errorSlider ?? '',
                      style: Get.textTheme.titleSmall?.copyWith(
                        fontSize: FontSize.s14,
                        fontWeight: .w500,
                      ),
                    ),
                    IconButton(
                      onPressed: controller.getSliders,
                      icon: Icon(
                        Icons.refresh,
                        color: Get.theme.colorScheme.onSurface,
                        size: 35,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : controller.sliders.isEmpty
          ? const SizedBox.shrink()
          : Padding(
              padding: const .symmetric(horizontal: 12),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  FlutterCarousel(
                    options: FlutterCarouselOptions(
                      aspectRatio: 327 / 144,
                      viewportFraction: .83,
                      padEnds: false,
                      autoPlay: true,
                      onPageChanged: (index, reason) =>
                          controller.onSliderChanged(index),
                      enableInfiniteScroll: false,
                      showIndicator: false,
                    ),
                    items: List.generate(controller.sliders.length, (index) {
                      final item = controller.sliders[index];
                      return InkWell(
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () => onTapNotificationPayload(
                          type: item.type,
                          payload: item.data,
                        ),
                        child: Padding(
                          padding: index == controller.sliders.length - 1
                              ? .zero
                              : const EdgeInsetsDirectional.only(end: 16),
                          child: AppImage(
                            image: item.mediaUrl,
                            width: 327,
                            height: 144,
                            radius: 12,
                            fit: .cover,
                          ),
                        ),
                      );
                    }),
                  ),
                  13.verticalSpace,
                  AnimatedSmoothIndicator(
                    activeIndex: controller.currentSliderIndex,
                    count: controller.sliders.length,
                    effect: ExpandingDotsEffect(
                      dotHeight: 10,
                      dotWidth: 10,
                      activeDotColor: Get.theme.colorScheme.primary,
                      dotColor: Get.theme.colorScheme.tertiaryFixed,
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
