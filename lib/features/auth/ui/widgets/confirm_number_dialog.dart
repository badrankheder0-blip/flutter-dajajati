import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ConfirmNumberDialog extends StatelessWidget {
  final String phone;
  final void Function()? onTap;

  const ConfirmNumberDialog({super.key, required this.phone, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: .min,
              spacing: 24,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    AppStrings.areYouSureAboutThePhoneNumber.tr,
                    textAlign: .center,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontSize: FontSize.s20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Column(
                  spacing: 8,
                  children: [
                    Text(
                      phone,
                      textDirection: .ltr,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    InkWell(
                      onTap: Get.back,
                      child: Text(
                        AppStrings.generalEdit.tr,
                        style: Get.textTheme.labelSmall?.copyWith(
                          fontSize: FontSize.s16,
                          fontWeight: .w400,
                          color: Get.theme.colorScheme.primaryContainer,
                          decoration: .underline,
                          decorationColor:
                              Get.theme.colorScheme.primaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: onTap,
                  child: Text(AppStrings.confirm.tr),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(Icons.close),
          ),
        ],
      ),
    );
  }
}
