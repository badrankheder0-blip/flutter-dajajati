import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/cart/ui/widgets/cart_bottom_sheet_widget.dart';
import 'package:dajajati/features/home/controllers/category_details_controller.dart';
import 'package:dajajati/features/home/ui/widgets/category_details_widgets/category_details_category_list.dart';
import 'package:dajajati/features/home/ui/widgets/category_details_widgets/category_details_product_list.dart';
import 'package:dajajati/features/home/ui/widgets/category_details_widgets/category_details_slider_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryDetailsPage extends GetView<CategoryDetailsController> {
  const CategoryDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.whatWouldYouLikeToOrder.tr),
      body: CustomScrollView(
        slivers: [
          16.verticalSpace.toSliver,
          const CategoryDetailsCategoryList().toSliver,
          32.verticalSpace.toSliver,
          const CategoryDetailsSliderWidget().toSliver,
          const CategoryDetailsProductList(),
        ],
      ),
      bottomNavigationBar: Obx(
        () => controller.cartController.products.isEmpty
            ? const SizedBox.shrink()
            : const CartBottomSheetWidget(),
      ),
    );
  }
}
