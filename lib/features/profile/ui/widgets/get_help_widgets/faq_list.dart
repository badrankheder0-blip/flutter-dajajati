import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/profile/controllers/get_help_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'faq_item.dart';

class FaqList extends GetView<GetHelpController> {
  const FaqList({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: controller.getFaqs,
      child: Obx(
        () => CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            if (controller.loadingFaqs)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(child: LoopingVideo(path: UiAssets.loading)),
              )
            else if (controller.errorFaqs != null)
              SliverFillRemaining(
                hasScrollBody: false,
                child: ApiErrorWidget(type: controller.errorFaqs!),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6.5,
                  vertical: 34,
                ),
                sliver: SliverList.separated(
                  itemBuilder: (context, index) =>
                      FaqItem(item: controller.faqs[index]),
                  separatorBuilder: (context, index) => 22.verticalSpace,
                  itemCount: controller.faqs.length,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
