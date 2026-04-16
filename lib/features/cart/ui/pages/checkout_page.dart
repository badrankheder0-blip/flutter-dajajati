import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/cart/controllers/checkout_controller.dart';
import 'package:dajajati/features/cart/ui/widgets/checkout_widgets/checkout_address_section.dart';
import 'package:dajajati/features/cart/ui/widgets/checkout_widgets/checkout_bill_widget.dart';
import 'package:dajajati/features/cart/ui/widgets/checkout_widgets/checkout_time_section.dart';
import 'package:dajajati/features/cart/ui/widgets/checkout_widgets/discount_section.dart';
import 'package:dajajati/features/cart/ui/widgets/checkout_widgets/payment_method_section.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/general_error_widget.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class CheckoutPage extends GetView<CheckoutController> {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.bill.tr),
      body: Obx(
        () => Stack(
          alignment: .center,
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  const CheckoutAddressSection(),
                  if (!controller.isDelivery()) const CheckoutTimeSection(),
                  const PaymentMethodSection(),
                  const DiscountSection(),
                  const CheckoutBillWidget(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: ElevatedButton(
                      onPressed: controller.isDelivery()
                          ? controller.deliveryCost.inZone
                                ? controller.createOrder
                                : null
                          : controller.createOrder,
                      child:
                          controller.loadingDeliveryCost ||
                              controller.loadingCreateOrder
                          ? const CupertinoActivityIndicator()
                          : Row(
                              mainAxisAlignment: .spaceBetween,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                            '${controller.cartController.products.length}',
                                        style: Get.textTheme.labelSmall
                                            ?.copyWith(
                                              fontSize: FontSize.s11,
                                              fontWeight: .w500,
                                              color: Get
                                                  .theme
                                                  .colorScheme
                                                  .tertiaryFixed,
                                            ),
                                      ),
                                      TextSpan(
                                        text: ' ${AppStrings.item.tr}',
                                        style: Get.textTheme.labelSmall
                                            ?.copyWith(
                                              fontSize: FontSize.s11,
                                              fontWeight: .w700,
                                              color: Get
                                                  .theme
                                                  .colorScheme
                                                  .tertiaryFixed,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(AppStrings.submitOrder.tr),
                                const SizedBox.shrink(),
                              ],
                            ),
                    ),
                  ),
                  if (!controller.deliveryCost.inZone &&
                      controller.isDelivery())
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: GeneralErrorWidget(
                        error: controller.deliveryCost.message,
                      ),
                    ),
                  if (controller.addressController.selectdAddress.id == 0 &&
                      controller.isDelivery())
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: GeneralErrorWidget(
                        error: AppStrings.pleaseSelectAddress.tr,
                      ),
                    ),
                  45.verticalSpace,
                ],
              ),
            ),
            if (controller.startAnimation)
              Lottie.asset(
                UiAssets.confetti,
                controller: controller.animationController,
                onLoaded: (composition) {
                  controller.animationController
                    ..duration = composition.duration
                    ..forward();
                },
              ),
          ],
        ),
      ),
    );
  }
}
