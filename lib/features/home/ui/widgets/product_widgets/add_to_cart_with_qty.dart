import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/product_controller.dart';
import 'package:dajajati/features/home/data/enum/product_status.dart';
import 'package:dajajati/features/home/ui/widgets/product_widgets/product_qty_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddToCartWithQty extends GetView<ProductController> {
  const AddToCartWithQty({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Opacity(
        opacity:
            !controller.isOffer &&
                controller.product.status == ProductStatus.inActive
            ? .5
            : 1,
        child: Container(
          width: 1.w(context),
          margin: const .symmetric(vertical: 20, horizontal: 9),
          padding: const .symmetric(horizontal: 8, vertical: 12),
          decoration: BoxDecoration(
            color: Get.theme.cardColor,
            borderRadius: .circular(12),
            boxShadow: [
              BoxShadow(
                color: Get.theme.shadowColor.withAlpha(50),
                offset: const Offset(0, 6),
                blurRadius: 20,
              ),
            ],
          ),
          child: Row(
            spacing: 15,
            children: [
              Expanded(
                child: Obx(
                  () => ElevatedButton(
                    onPressed: controller.addProductToCart,
                    child: controller.cartController.loadingCart
                        ? const CupertinoActivityIndicator()
                        : Text(AppStrings.addToCart.tr),
                  ),
                ),
              ),
              Obx(
                () => ProductQtyWidget(
                  qty: controller.productQty,
                  onTapDecrease: controller.onTapDecrease,
                  onTapIncrease: controller.onTapIncrease,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
