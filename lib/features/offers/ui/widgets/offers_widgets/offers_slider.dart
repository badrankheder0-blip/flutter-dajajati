import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/offers/controllers/offers_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OffersSlider extends GetView<OffersController> {
  const OffersSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const .symmetric(vertical: 10),
      sliver: Column(
        children: [
          FlutterCarousel(
            options: FlutterCarouselOptions(
              aspectRatio: 306 / 144,
              viewportFraction: 1,
              padEnds: true,
              autoPlay: true,
              onPageChanged: (index, reason) =>
                  controller.onSliderChanged(index),
              enableInfiniteScroll: true,
              showIndicator: false,
            ),
            items: List.generate(3, (index) {
              return const AppImage(
                image: '',
                width: 327,
                height: 144,
                radius: 12,
                fit: .cover,
              );
            }),
          ),
          13.verticalSpace,
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Padding(
              padding: const .symmetric(horizontal: 44),
              child: Obx(
                () => AnimatedSmoothIndicator(
                  activeIndex: controller.currentIndex,
                  count: 3,
                  effect: ExpandingDotsEffect(
                    dotHeight: 10,
                    dotWidth: 10,
                    activeDotColor: Get.theme.colorScheme.primary,
                    dotColor: Get.theme.colorScheme.tertiaryFixed,
                  ),
                ),
              ),
            ),
          ),
          10.verticalSpace,
          Divider(
            color: Get.theme.colorScheme.primary.withAlpha(100),
            endIndent: 8,
            indent: 8,
            thickness: 3,
            height: 3,
          ),
          29.verticalSpace,
        ],
      ).toSliver,
    );
  }
}
