import 'package:dajajati/app/core/services/url_launcher_service.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'contact_support_item.dart';

class ContactSupportList extends StatelessWidget {
  const ContactSupportList({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 34),
      child: Column(
        children: [
          _buildCustomerService(),
          22.verticalSpace,
          _buildWebsite(),
          22.verticalSpace,
          _buildFacebook(),
        ],
      ),
    );
  }

  Widget _buildCustomerService() {
    return ContactSupportItem(
      title: AppStrings.contactCustomerService.tr,
      icon: const AppIcon(icon: UiAssets.headset),
      expandedContent: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _titleText(AppStrings.customerServiceDamascus.tr),
          _contentText(AppStrings.shortNumber.tr, isNumber: false),
          _contentText('8003'),
          _contentText('9091'),
          _contentText(AppStrings.mobile.tr, isNumber: false),
          _contentText('0987077445'),
          _contentText('0987077444'),
          _contentText('0987744440'),
          24.verticalSpace,
          _titleText('${AppStrings.aleppoGovernorate.tr}:'),
          Row(
            children: [
              _contentText('${AppStrings.landline1.tr}: ', isNumber: false),
              _contentText('0219905'),
            ],
          ),
          Row(
            children: [
              _contentText('${AppStrings.landline2.tr}: ', isNumber: false),
              _contentText('0219906'),
            ],
          ),
          _contentText('${AppStrings.mobile.tr} :', isNumber: false),
          _contentText('0987077447'),
          _contentText('0987077448'),
          24.verticalSpace,
          _titleText(AppStrings.complaintsService.tr),
          _contentText('0987744409'),
        ],
      ),
    );
  }

  Widget _buildWebsite() {
    return ContactSupportItem(
      title: AppStrings.website.tr,
      icon: const AppIcon(icon: UiAssets.lang),
      expandedContent: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: InkWell(
              onTap: () => UrlLauncherService.openUrl('https://dajajati.net/'),
              child: Text(
                AppStrings.ourWebsite.tr,
                textAlign: TextAlign.right,
                style: Get.textTheme.titleSmall?.copyWith(
                  fontSize: FontSize.s16,
                  fontWeight: FontWeight.bold,
                  decoration: .underline,
                  decorationColor: Get.theme.colorScheme.scrim,
                  decorationThickness: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFacebook() {
    return ContactSupportItem(
      title: AppStrings.facebook.tr,
      icon: const AppIcon(icon: UiAssets.facebook),
      expandedContent: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => UrlLauncherService.openUrl(
              'https://www.facebook.com/Dajajati/',
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              spacing: 8,
              children: [
                const CircleAvatar(
                  radius: 4,
                  backgroundColor: Color(0xFF1F83F4),
                ),
                Text(
                  AppStrings.dajajatiBroastedAndShawarma.tr,
                  style: Get.textTheme.titleSmall?.copyWith(
                    fontSize: FontSize.s16,
                    fontWeight: FontWeight.w400,
                    color: Get.theme.colorScheme.scrim,
                    decoration: TextDecoration.underline,
                    decorationColor: Get.theme.colorScheme.scrim,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _titleText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        textAlign: TextAlign.right,
        style: Get.textTheme.titleSmall?.copyWith(
          fontSize: FontSize.s16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _contentText(String text, {bool isNumber = true}) {
    return InkWell(
      onTap: isNumber
          ? () {
              UrlLauncherService.makePhoneCall(text);
            }
          : null,
      child: Text(
        text,
        textAlign: TextAlign.right,
        style: Get.textTheme.titleSmall?.copyWith(
          fontSize: FontSize.s16,
          fontWeight: isNumber ? FontWeight.w400 : FontWeight.w700,
          color: isNumber ? Get.theme.colorScheme.scrim : null,
        ),
      ),
    );
  }
}
