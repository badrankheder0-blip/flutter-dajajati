import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/orders/controllers/cancel_order_controller.dart';
import 'package:dajajati/features/orders/ui/widgets/cancel_order_widgets/cancel_order_reasons_list.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CancelOrderPage extends GetView<CancelOrderController> {
  const CancelOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.cancelOrder2.tr),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
        ).add(const .only(bottom: 20)),
        child: Obx(
          () => RadioGroup(
            onChanged: controller.onChangeSelectedReason,
            groupValue: controller.selectedReason,
            child: RefreshIndicator(
              onRefresh: controller.getCancelReasons,
              child: CustomScrollView(
                slivers: [
                  if (controller.loadingReasons)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: LoopingVideo(path: UiAssets.loading),
                      ),
                    )
                  else if (controller.errorReasone != null)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: ApiErrorWidget(type: controller.errorReasone!),
                    )
                  else ...[
                    const CancelOrderReasonsList(),
                    if (controller.selectedReason.id == 'other')
                      TextFormField(
                        minLines: 4,
                        maxLines: 4,
                        controller: controller.otherController,
                        decoration: InputDecoration(
                          hintText: AppStrings.anotherReason.tr,
                        ),
                      ).toSliver,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Obx(
        () => controller.loadingReasons
            ? const SizedBox.shrink()
            : controller.errorReasone != null
            ? const SizedBox.shrink()
            : SafeArea(
              child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                  ).add(const .only(bottom: 24, top: 10)),
                  child: ElevatedButton(
                    onPressed: controller.cancelOrder,
                    child: controller.loadingCancelOrder
                        ? const CupertinoActivityIndicator()
                        : Text(AppStrings.confirm.tr),
                  ),
                ),
            ),
      ),
    );
  }
}
