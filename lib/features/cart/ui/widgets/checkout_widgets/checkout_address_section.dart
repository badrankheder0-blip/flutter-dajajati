import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/cart/controllers/checkout_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'change_address_bottom_sheet.dart';
import 'checkout_address_item.dart';
import 'checkout_header_container.dart';

class CheckoutAddressSection extends GetView<CheckoutController> {
  const CheckoutAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CheckoutHeaderContainer(
          title: controller.isDelivery()
              ? AppStrings.myAddresses.tr
              : '${AppStrings.receiptFromBranch.tr} ${controller.cartController.selectedBranch!.name}',
          withAddressButton: controller.isDelivery(),
          onTapAddress: () => Get.bottomSheet(
            const ChangeAddressBottomSheet(),
            isScrollControlled: true,
          ),
        ),
        13.verticalSpace,
        Obx(
          () => CheckoutAddressItem(
            name: !controller.isDelivery()
                ? controller.cartController.selectedBranch!.address
                : controller.addressController.selectdAddress.name,
            area: !controller.isDelivery()
                ? controller.cartController.selectedBranch!.location
                : controller.addressController.selectdAddress.area,
          ),
        ),
        33.verticalSpace,
      ],
    );
  }
}
