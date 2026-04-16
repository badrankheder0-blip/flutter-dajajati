import 'package:dajajati/features/home/controllers/branch_controller.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BranchCardInfoWidget extends GetView<BranchController> {
  const BranchCardInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(horizontal: 20, vertical: 16),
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
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            controller.branch.name,
            style: Get.textTheme.labelSmall?.copyWith(
              fontWeight: .w400,
              fontSize: FontSize.s20,
            ),
          ),
          Text(
            controller.branch.address,
            style: Get.textTheme.labelSmall?.copyWith(
              fontWeight: .w400,
              fontSize: FontSize.s10,
              color: Get.theme.colorScheme.tertiaryFixedDim,
            ),
          ),
          // 12.verticalSpace,
          // Row(
          //   spacing: 4,
          //   children: [
          //     const AppIcon(icon: UiAssets.navigation),
          //     Text(
          //       '5 km',
          //       textDirection: .ltr,
          //       style: Get.textTheme.labelSmall?.copyWith(
          //         fontWeight: .w400,
          //         fontSize: FontSize.s12,
          //         color: Get.theme.colorScheme.tertiaryFixedDim,
          //       ),
          //     ),
          //   ],
          // ),
          // 12.verticalSpace,
          // Container(
          //   padding: const .symmetric(vertical: 4, horizontal: 8),
          //   decoration: BoxDecoration(
          //     color: Get.theme.colorScheme.onTertiaryFixed.withAlpha(50),
          //     borderRadius: .circular(8),
          //   ),
          //   child: Text(
          //     'حسومات على الوجبات',
          //     style: Get.textTheme.labelSmall?.copyWith(
          //       fontSize: FontSize.s10,
          //       fontWeight: .w400,
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
