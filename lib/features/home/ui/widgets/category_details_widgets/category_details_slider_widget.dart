import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/category_details_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_image.dart';
import 'package:dajajati/features/shared/ui/widgets/loading/custom_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CategoryDetailsSliderWidget extends GetView<CategoryDetailsController> {
  const CategoryDetailsSliderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: 12),
      child: Obx(
        () => Column(
          children: [
            if (controller.loadingSlider)
              AspectRatio(
                aspectRatio: 327 / 144,
                child: CustomShimmer.rectangle(radius: 12),
              )
            else ...[
              if (controller.errorSlider != null)
                ApiErrorWidget(type: controller.errorSlider!)
              else ...[
                if (controller.sliders.isEmpty)
                  const SizedBox.shrink()
                else ...[
                  FlutterCarousel(
                    options: FlutterCarouselOptions(
                      aspectRatio: 327 / 144,
                      padEnds: true,
                      enlargeCenterPage: true,
                      autoPlay: true,
                      onPageChanged: (index, reason) =>
                          controller.onSliderChanged(index),
                      enableInfiniteScroll: true,
                      showIndicator: false,
                      viewportFraction: 1,
                    ),
                    items: controller.sliders.map((i) {
                      return InkWell(
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () => onTapNotificationPayload(
                          type: i.type,
                          payload: i.data,
                        ),
                        child: AppImage(
                          image: i.mediaUrl,
                          width: 327,
                          height: 144,
                          radius: 12,
                          fit: .cover,
                        ),
                      );
                    }).toList(),
                  ),
                  13.verticalSpace,
                  AnimatedSmoothIndicator(
                    activeIndex: controller.currentSliderIndex,
                    count: controller.sliders.length,
                    effect: ExpandingDotsEffect(
                      dotHeight: 6,
                      dotWidth: 6,
                      activeDotColor: Get.theme.colorScheme.primary,
                      dotColor: Get.theme.colorScheme.tertiaryFixed,
                    ),
                  ),
                ],
              ],
            ],
          ],
        ),
      ),
    );
  }
}
