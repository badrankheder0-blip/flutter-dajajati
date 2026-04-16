import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/home/data/enum/branch_status.dart';
import 'package:dajajati/features/home/domain/entities/branch_entity.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_image.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeBranchItem extends StatelessWidget {
  final BranchEntity item;

  const HomeBranchItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.toNamed(AppRoutes.branchRoute, arguments: item.id),
      child: Container(
        decoration: BoxDecoration(
          color: Get.theme.cardColor,
          borderRadius: .circular(8),
        ),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const .only(
                    topLeft: .circular(8),
                    topRight: .circular(8),
                  ),
                  child: AppImage(
                    image: item.imageUrl,
                    width: 342,
                    height: 180,
                    fit: .cover,
                  ),
                ),
                if (item.status == BranchStatus.closed ||
                    item.status == BranchStatus.highPressure ||
                    item.status == BranchStatus.mediumPressure)
                  Positioned.fill(
                    child: Container(
                      alignment: .center,
                      decoration: const BoxDecoration(
                        borderRadius: .only(
                          topLeft: .circular(8),
                          topRight: .circular(8),
                        ),
                        color: Color(0xB8B8B8B8),
                      ),
                      child: Text(
                        getStatusMessage(),
                        style: Get.textTheme.titleSmall?.copyWith(
                          fontSize: FontSize.s14,
                          fontWeight: .w500,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(9),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          item.name,
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontWeight: .w500,
                            fontSize: FontSize.s16,
                          ),
                        ),
                        Row(
                          spacing: 4,
                          children: [
                            AppIcon(
                              icon: UiAssets.mapPoint,
                              color: Get.theme.colorScheme.primaryContainer,
                            ),
                            Flexible(
                              child: Text(
                                item.address,
                                style: Get.textTheme.labelSmall?.copyWith(
                                  color: Get.theme.colorScheme.inversePrimary,
                                  fontSize: FontSize.s12,
                                  fontWeight: .w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Stack(
                    alignment: AlignmentDirectional.bottomEnd,
                    children: [
                      const AppIcon(icon: UiAssets.chickenLogo),
                      Container(
                        width: 11,
                        height: 11,
                        decoration: BoxDecoration(
                          color: getStatusColor(),
                          shape: .circle,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color getStatusColor() {
    switch (item.status) {
      case BranchStatus.closed:
        return Get.theme.colorScheme.outline;
      case BranchStatus.open:
        return Get.theme.colorScheme.inverseSurface;
      case BranchStatus.mediumPressure:
        return Get.theme.colorScheme.primaryContainer;
      case BranchStatus.highPressure:
        return Get.theme.colorScheme.primaryContainer;
      case BranchStatus.ready:
        return Get.theme.colorScheme.inverseSurface;
    }
  }

  String getStatusMessage() {
    switch (item.status) {
      case BranchStatus.closed:
        return AppStrings.theRestaurantIsCurrentlyClosed.tr;
      case BranchStatus.open:
        return '';
      case BranchStatus.mediumPressure:
        return AppStrings.ordersCannotBeAcceptedFromThisBranchAtThisTime.tr;
      case BranchStatus.highPressure:
        return AppStrings.ordersCannotBeAcceptedFromThisBranchAtThisTime.tr;
      case BranchStatus.ready:
        return '';
    }
  }
}
