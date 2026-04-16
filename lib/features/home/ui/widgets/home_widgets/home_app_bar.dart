import 'dart:io';

import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/home_controller.dart';
import 'package:dajajati/features/home/data/enum/ordering_process.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'order_process_bottom_sheet.dart';

class HomeAppBar extends GetView<HomeController>
    implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: .center,
      clipBehavior: .none,
      children: [
        Container(
          height: 175,
          color: Get.theme.colorScheme.primary,
          padding: Platform.isIOS
              ? const .symmetric(horizontal: 24, vertical: 5)
              : const .all(24),
          child: SafeArea(
            child: Row(
              crossAxisAlignment: .start,
              children: [
                Expanded(
                  child: Obx(
                    () => InkWell(
                      onTap: () => Get.bottomSheet(
                        const OrderProcessBottomSheet(),
                        isScrollControlled: true,
                      ),
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            '${AppStrings.orderStatus.tr}: ${controller.orderProcessValue.name.tr}',
                            style: Get.textTheme.labelSmall?.copyWith(
                              fontWeight: .w500,
                              fontSize: FontSize.s14,
                              color: Get.theme.colorScheme.onTertiary,
                            ),
                          ),
                          if (controller.orderProcessValue ==
                              OrderingProcess.delivery)
                            Row(
                              spacing: 4,
                              children: [
                                Flexible(
                                  child: Text(
                                    controller
                                        .myAddressController
                                        .selectdAddress
                                        .area,
                                    maxLines: 1,
                                    overflow: .ellipsis,
                                    style: Get.textTheme.labelSmall?.copyWith(
                                      fontSize: FontSize.s16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Get.theme.colorScheme.onSurface,
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () => Get.toNamed(AppRoutes.favoriteRoute),
                  child: const AppIcon(icon: UiAssets.favorite),
                ),
                13.horizontalSpace,
                Obx(
                  () => Stack(
                    clipBehavior: .none,
                    children: [
                      InkWell(
                        onTap: () => Get.toNamed(AppRoutes.cartRoute),
                        child: const AppIcon(icon: UiAssets.cart),
                      ),
                      if (controller.cartController.products.isNotEmpty)
                        PositionedDirectional(
                          top: -15,
                          end: 0,
                          child: Container(
                            padding: const .all(6),
                            decoration: BoxDecoration(
                              color: Get.theme.colorScheme.error,
                              shape: .circle,
                            ),
                            child: Text(
                              controller.cartController.products.length
                                  .toString(),
                              style: Get.textTheme.titleSmall?.copyWith(
                                fontSize: FontSize.s12,
                                fontWeight: .w500,
                                height: 2,
                                color: Get.theme.colorScheme.onPrimary,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                13.horizontalSpace,
                Obx(
                  () => Stack(
                    clipBehavior: .none,
                    children: [
                      InkWell(
                        onTap: () => Get.toNamed(AppRoutes.notificationRoute),
                        child: const AppIcon(icon: UiAssets.notification),
                      ),
                      if (controller.notificationCount != 0)
                        PositionedDirectional(
                          top: -15,
                          end: 0,
                          child: Container(
                            padding: const .all(6),
                            decoration: BoxDecoration(
                              color: Get.theme.colorScheme.error,
                              shape: .circle,
                            ),
                            child: Text(
                              controller.notificationCount.toString(),
                              style: Get.textTheme.titleSmall?.copyWith(
                                fontSize: FontSize.s12,
                                fontWeight: .w500,
                                height: 2,
                                color: Get.theme.colorScheme.onPrimary,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          width: 1.w(context) - 48,
          bottom: -25,
          child: Obx(
            () => controller.loadingProgressPoint
                ? Container(
                    padding: const .symmetric(horizontal: 8, vertical: 10),
                    decoration: BoxDecoration(
                      color: Get.theme.cardColor,
                      borderRadius: .circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Get.theme.shadowColor.withAlpha(62),
                          blurRadius: 4,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Center(child: CupertinoActivityIndicator()),
                  )
                : Container(
                    padding: const .symmetric(horizontal: 8, vertical: 10),
                    decoration: BoxDecoration(
                      color: Get.theme.cardColor,
                      borderRadius: .circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Get.theme.shadowColor.withAlpha(62),
                          blurRadius: 4,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ListTile(
                      leading: const AppIcon(icon: UiAssets.chickenLogo),
                      title: Column(
                        crossAxisAlignment: .start,
                        spacing: 16,
                        children: [
                          Text(
                            AppStrings.dajajatiPointsStore.tr,
                            style: Get.textTheme.labelSmall?.copyWith(
                              fontWeight: .w500,
                              fontSize: FontSize.s12,
                            ),
                          ),
                          LinearProgressIndicator(
                            color: Get.theme.colorScheme.primary,
                            backgroundColor: Get.theme.colorScheme.primary
                                .withAlpha(45),
                            value: controller.progress.progressPercent / 100,
                            borderRadius: .circular(30),
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: .min,
                        crossAxisAlignment: .end,
                        children: [
                          Align(
                            alignment: .bottomCenter,
                            child: Obx(
                              () => Text(
                                '${controller.profileController.balance} ${AppStrings.point.tr}',
                                style: Get.textTheme.labelSmall?.copyWith(
                                  fontSize: FontSize.s11,
                                  fontWeight: .w300,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      contentPadding: .zero,
                      onTap: () => Get.toNamed(AppRoutes.pointStoreRoute),
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(175);
}
