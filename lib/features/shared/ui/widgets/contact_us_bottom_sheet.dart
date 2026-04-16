import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/services/url_launcher_service.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContactUsBottomSheet extends StatelessWidget {
  const ContactUsBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: .8.h(context)),
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          16.verticalSpace,
          Center(
            child: Container(
              width: 62,
              height: 4,
              decoration: BoxDecoration(
                color: Get.theme.dividerColor,
                borderRadius: BorderRadius.circular(11),
              ),
            ),
          ),
          16.verticalSpace,
          Expanded(
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 16,
              ).add(const EdgeInsets.only(bottom: 35)),
              children: [
                Text(
                  AppStrings.welcome.tr,
                  textAlign: TextAlign.center,
                  style: Get.textTheme.titleSmall?.copyWith(
                    fontSize: FontSize.s20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                8.verticalSpace,
                Text(
                  AppStrings.thanksForChoosingDajajati.tr,
                  textAlign: TextAlign.center,
                  style: Get.textTheme.titleSmall?.copyWith(
                    fontSize: FontSize.s16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                20.verticalSpace,
                Text(
                  AppStrings.forInquiriesContactUs.tr,
                  textAlign: TextAlign.start,
                  style: Get.textTheme.titleSmall?.copyWith(
                    fontSize: FontSize.s14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                24.verticalSpace,
                _buildSection(AppStrings.customerServiceDamascus.tr, [
                  (number: '8003', label: AppStrings.shortNumber.tr),
                  (number: '9091', label: AppStrings.shortNumber.tr),
                  (number: '0987077445', label: AppStrings.mobile.tr),
                  (number: '0987077444', label: AppStrings.mobile.tr),
                  (number: '0987744440', label: AppStrings.mobile.tr),
                ]),
                20.verticalSpace,
                _buildSection(AppStrings.aleppoGovernorate.tr, [
                  (number: '0219905', label: AppStrings.landline1.tr),
                  (number: '0219906', label: AppStrings.landline2.tr),
                  (number: '0987077447', label: AppStrings.mobile.tr),
                  (number: '0987077448', label: AppStrings.mobile.tr),
                ]),
                20.verticalSpace,
                _buildSection(AppStrings.complaintsService.tr, [
                  (number: '0987744409', label: AppStrings.mobile.tr),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    String title,
    List<({String number, String label})> items,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Get.theme.primaryColor,
                shape: BoxShape.circle,
              ),
              child: SizedBox(
                width: 18,
                height: 18,
                child: AppIcon(
                  icon: UiAssets.phone,
                  color: Get.theme.colorScheme.secondary,
                ),
              ),
            ),
            12.horizontalSpace,
            Text(
              title,
              style: Get.textTheme.titleSmall?.copyWith(
                fontSize: FontSize.s16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        12.verticalSpace,
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: items
              .map((item) => _buildPhoneChip(item.number, item.label))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildPhoneChip(String number, String label) {
    return InkWell(
      onTap: () => _callNumber(number),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Get.theme.cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Get.theme.dividerColor, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Get.theme.shadowColor.withAlpha(8),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: Get.textTheme.titleSmall?.copyWith(
                fontSize: FontSize.s11,
                color: Get.theme.hintColor.withAlpha(160),
                fontWeight: FontWeight.w600,
              ),
            ),
            6.verticalSpace,
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 16,
                  height: 16,
                  child: AppIcon(
                    icon: UiAssets.phone,
                    color: Get.theme.colorScheme.secondary,
                  ),
                ),
                8.horizontalSpace,
                Text(
                  number,
                  textDirection: TextDirection.ltr,
                  style: Get.textTheme.titleSmall?.copyWith(
                    fontSize: FontSize.s15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _callNumber(String number) async {
    UrlLauncherService.makePhoneCall(number);
  }
}
