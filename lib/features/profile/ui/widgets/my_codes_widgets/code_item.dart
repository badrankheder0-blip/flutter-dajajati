import 'package:dajajati/app/core/services/copy_service.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/ui/widgets/point_store/points_gift_item.dart';
import 'package:dajajati/features/profile/domain/entities/my_codes_entity.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CodeItem extends StatelessWidget {
  final MyCodesEntity item;

  const CodeItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        border: .all(
          color: Get.theme.colorScheme.tertiaryContainer,
          strokeAlign: BorderSide.strokeAlignInside,
        ),
        borderRadius: .circular(12),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                item.reward.rewardName,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontSize: FontSize.s14,
                  fontWeight: .w700,
                ),
              ),
              PointEligibleWidget(status: item.status),
            ],
          ),
          15.verticalSpace,
          Text(
            item.reward.description,
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: FontSize.s12,
              fontWeight: .w400,
              color: Get.theme.colorScheme.primaryFixed,
            ),
          ),
          7.verticalSpace,
          Center(
            child: ElevatedButton(
              onPressed: () {
                CopyService.copyToClipboard(text: item.code);
              },
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(
                  Get.theme.colorScheme.primary.withAlpha(38),
                ),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(borderRadius: .circular(12)),
                ),
              ),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  const SizedBox.shrink(),
                  Text(
                    item.code,
                    textDirection: .ltr,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontWeight: .w700,
                      fontSize: FontSize.s12,
                    ),
                  ),
                  const AppIcon(icon: UiAssets.copy),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
