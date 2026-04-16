import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/date_time_extension.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/home_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/contact_us_bottom_sheet.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/features/shared/ui/widgets/tracking/tracking_row.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeTrackOrderWidget extends GetView<HomeController> {
  const HomeTrackOrderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.w(context),
      padding: const .all(12),
      margin: const .symmetric(vertical: 34, horizontal: 12),
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        borderRadius: .circular(10),
        border: .all(color: Get.theme.colorScheme.tertiaryContainer),
      ),
      child: Obx(() {
        final item = controller.mainController.currentOrder!;
        return Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              spacing: 4,
              children: [
                const AppIcon(icon: UiAssets.point),
                Expanded(
                  child: Text(
                    item.isPickup ? item.branch.name : item.userAddress.area,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontSize: FontSize.s13,
                      fontWeight: .w700,
                    ),
                  ),
                ),
                Text(
                  '#${item.id}',
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w500,
                    fontSize: FontSize.s11,
                    color: Get.theme.colorScheme.primaryFixed,
                  ),
                ),
              ],
            ),
            17.verticalSpace,
            if (!item.isPickup) ...[
              Text(
                '${AppStrings.expectedDeliveryTime.tr}: ${DateTime.parse(item.createdAt).toLocal().add(item.estimatedDeliveryTime.toInt().minutes).getTime}',
                style: Get.textTheme.labelSmall?.copyWith(
                  fontSize: FontSize.s13,
                  fontWeight: .w500,
                ),
              ),
              12.verticalSpace,
            ],
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TrackingRow(status: item.status, isPickup: item.isPickup),
            ),
            17.verticalSpace,
            Text(
              item.status.name.tr,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w500,
                fontSize: FontSize.s13,
              ),
            ),
            10.verticalSpace,
            const Divider(height: 0),
            Row(
              children: [
                TrackOrderButtons(
                  title: AppStrings.trackOrder,
                  icon: UiAssets.taskSquare,
                  onTap: () {
                    if (item.isPickup) {
                      Get.toNamed(
                        AppRoutes.branchLocationRoute,
                        arguments: {
                          'name': item.branch.name,
                          'lat': num.parse(item.branch.latitude).toDouble(),
                          'lng': num.parse(item.branch.longitude).toDouble(),
                        },
                      );
                    } else {
                      Get.toNamed(
                        AppRoutes.trackOrderRoute,
                        arguments: item.id,
                      );
                    }
                  },
                ),
                const SizedBox(height: 43, child: VerticalDivider(width: 24)),
                TrackOrderButtons(
                  title: AppStrings.contactCustomerService,
                  icon: UiAssets.taskSquare,
                  onTap: () => Get.bottomSheet(
                    const ContactUsBottomSheet(),
                    isScrollControlled: true,
                  ),
                ),
              ],
            ),
          ],
        );
      }),
    );
  }
}

class TrackOrderButtons extends StatelessWidget {
  final String title;
  final String icon;
  final void Function()? onTap;

  const TrackOrderButtons({
    super.key,
    required this.title,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Row(
            mainAxisAlignment: .center,
            spacing: 8,
            children: [
              AppIcon(icon: icon),
              Flexible(
                child: Text(
                  title.tr,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s12,
                    fontWeight: .w500,
                    color: Get.theme.colorScheme.primaryFixed,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
