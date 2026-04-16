import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/order_process_controller.dart';
import 'package:dajajati/features/home/data/enum/ordering_process.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderProcessBottomSheet extends GetView<OrderProcessController> {
  const OrderProcessBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        constraints: BoxConstraints(maxHeight: .8.h(context)),
        padding: const .symmetric(horizontal: 10, vertical: 36),
        decoration: BoxDecoration(
          color: Get.theme.cardColor,
          borderRadius: const .vertical(top: .circular(12)),
        ),
        child: Obx(
          () => RadioGroup(
            groupValue: controller.orderProcessValue,
            onChanged: (value) => controller.onOrderProcessChanged(value!),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: .min,
                children: [
                  Text(
                    AppStrings.selectTheOrderProcess.tr,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontWeight: .w700,
                      fontSize: FontSize.s22,
                    ),
                  ),
                  33.verticalSpace,
                  RadioListTile(
                    value: OrderingProcess.delivery,
                    controlAffinity: ListTileControlAffinity.trailing,
                    contentPadding: .zero,
                    title: Row(
                      spacing: 9,
                      children: [
                        Image.asset(UiAssets.foodDelivery, width: 45, height: 45),
                        Flexible(
                          child: Text(
                            AppStrings
                                .deliveryOfTheOrderToTheSpecifiedLocation
                                .tr,
                            style: Get.textTheme.labelSmall?.copyWith(
                              fontWeight: .w500,
                              fontSize: FontSize.s16,
                              color: Get.theme.colorScheme.secondaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  AnimatedCrossFade(
                    firstChild: Column(
                      children: [
                        if (controller.isLoadingAddress)
                          const Center(child: CupertinoActivityIndicator())
                        else
                          RadioGroup(
                            groupValue: controller.selectedAddress,
                            onChanged: controller.onChangeSelectedAddress,
                            child: ListView.separated(
                              itemBuilder: (context, index) {
                                return RadioListTile(
                                  value: controller.myAddresses[index],
                                  controlAffinity:
                                      ListTileControlAffinity.trailing,
                                  contentPadding: .zero,
                                  title: Column(
                                    spacing: 9,
                                    crossAxisAlignment: .start,
                                    children: [
                                      Text(
                                        controller.myAddresses[index].name,
                                        style: Get.textTheme.labelSmall?.copyWith(
                                          fontWeight: .w700,
                                          fontSize: FontSize.s14,
                                          color: Get
                                              .theme
                                              .colorScheme
                                              .secondaryContainer,
                                        ),
                                      ),
                                      Text(
                                        controller.myAddresses[index].area,
                                        style: Get.textTheme.labelSmall?.copyWith(
                                          fontWeight: .w700,
                                          fontSize: FontSize.s16,
                                          color: Get
                                              .theme
                                              .colorScheme
                                              .secondaryContainer,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              separatorBuilder: (context, index) =>
                                  const Divider(),
                              itemCount: controller.myAddresses.length,
                            ),
                          ),
                        20.verticalSpace,
                        ElevatedButton(
                          onPressed: () => Get.toNamed(AppRoutes.addAddressRoute),
                          style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(
                              Get.theme.colorScheme.primary.withAlpha(52),
                            ),
                            shape: WidgetStatePropertyAll(
                              RoundedRectangleBorder(borderRadius: .circular(12)),
                            ),
                            padding: const WidgetStatePropertyAll(
                              .symmetric(vertical: 8, horizontal: 16),
                            ),
                            fixedSize: .all(Size.fromWidth(1.w(context))),
                          ),
                          child: Row(
                            spacing: 8,
                            children: [
                              const Icon(Icons.add, size: 28),
                              Text(
                                AppStrings.addNewAddress.tr,
                                style: Get.textTheme.labelSmall?.copyWith(
                                  fontSize: FontSize.s14,
                                  fontWeight: .w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        20.verticalSpace,
                      ],
                    ),
                    secondChild: const SizedBox.shrink(),
                    crossFadeState:
                        controller.orderProcessValue == OrderingProcess.receive
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    duration: const Duration(milliseconds: 200),
                  ),
                  RadioListTile(
                    value: OrderingProcess.receive,
                    controlAffinity: ListTileControlAffinity.trailing,
                    contentPadding: .zero,
                    title: Row(
                      spacing: 9,
                      children: [
                        Image.asset(
                          UiAssets.foodDelivery2,
                          width: 45,
                          height: 45,
                        ),
                        Flexible(
                          child: Text(
                            AppStrings
                                .iWillPickUpTheOrderMyselfFromTheSpecifiedBranch
                                .tr,
                            style: Get.textTheme.labelSmall?.copyWith(
                              fontWeight: .w500,
                              fontSize: FontSize.s16,
                              color: Get.theme.colorScheme.secondaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  27.verticalSpace,
                  ElevatedButton(
                    onPressed: controller.onTapConfirm,
                    style: ButtonStyle(
                      fixedSize: .all(Size.fromWidth(1.w(context))),
                    ),
                    child: Text(
                      AppStrings.confirm.tr,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s14,
                        fontWeight: .w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
