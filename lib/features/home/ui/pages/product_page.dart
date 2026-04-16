import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/home/controllers/product_controller.dart';
import 'package:dajajati/features/home/ui/widgets/product_widgets/product_extra_widget.dart';
import 'package:dajajati/features/home/ui/widgets/product_widgets/product_image_widget.dart';
import 'package:dajajati/features/home/ui/widgets/product_widgets/product_info_widget.dart';
import 'package:dajajati/features/home/ui/widgets/product_widgets/add_to_cart_with_qty.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductPage extends GetView<ProductController> {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: RefreshIndicator(
          onRefresh: controller.isOffer
              ? controller.getOfferById
              : controller.getProduct,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              if (controller.loadingProduct)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: LoopingVideo(path: UiAssets.loading)),
                )
              else if (controller.errorProduct != null)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: ApiErrorWidget(type: controller.errorProduct!),
                )
              else ...[
                const ProductImageWidget().toSliver,
                13.verticalSpace.toSliver,
                const ProductInfoWidget().toSliver,
                12.verticalSpace.toSliver,
                if (controller.product.productOptions.isNotEmpty) ...[
                  const ProductExtraWidget().toSliver,
                  33.verticalSpace.toSliver,
                ],
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: TextFormField(
                    maxLines: 4,
                    minLines: 4,
                    controller: controller.noteController,
                    onTapOutside: (event) => FocusScope.of(context).unfocus(),
                    decoration: InputDecoration(
                      hintText: AppStrings
                          .pleaseLetUsKnowIfYouHaveAnyAdditionalComments
                          .tr,
                    ),
                  ),
                ).toSliver,
                20.verticalSpace.toSliver,
              ],
            ],
          ),
        ),
        bottomNavigationBar: controller.errorProduct != null ||controller.loadingProduct
            ? null
            : const AddToCartWithQty(),
      ),
    );
  }
}
