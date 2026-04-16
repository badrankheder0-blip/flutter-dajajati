import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/cart/controllers/change_address_controller.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangeAddressBottomSheet extends GetView<ChangeAddressController> {
  const ChangeAddressBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: 1.w(context),
        decoration: BoxDecoration(
          color: Get.theme.cardColor,
          borderRadius: const .vertical(top: .circular(12)),
        ),
        padding: const .symmetric(horizontal: 10, vertical: 36),
        constraints: BoxConstraints(maxHeight: .8.h(context)),
        child: SingleChildScrollView(
          child: Obx(
            () => Column(
              mainAxisSize: .min,
              children: [
                Text(
                  AppStrings.changeAddress.tr,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w700,
                    fontSize: FontSize.s22,
                  ),
                ),
                20.verticalSpace,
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
                          controlAffinity: ListTileControlAffinity.trailing,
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
                                  color: Get.theme.colorScheme.secondaryContainer,
                                ),
                              ),
                              Text(
                                controller.myAddresses[index].area,
                                style: Get.textTheme.labelSmall?.copyWith(
                                  fontWeight: .w700,
                                  fontSize: FontSize.s16,
                                  color: Get.theme.colorScheme.secondaryContainer,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (context, index) => const Divider(),
                      itemCount: controller.myAddresses.length,
                    ),
                  ),
                23.verticalSpace,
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
                28.verticalSpace,
                ElevatedButton(
                  onPressed: controller.onTapConfirm,
                  child: Text(AppStrings.confirm.tr),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
