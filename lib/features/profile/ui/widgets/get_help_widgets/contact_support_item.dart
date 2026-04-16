import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContactSupportItem extends StatelessWidget {
  final String title;
  final Widget icon;
  final Widget expandedContent;

  const ContactSupportItem({
    super.key,
    required this.title,
    required this.icon,
    required this.expandedContent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Get.theme.dividerColor, width: 1.5),
      ),
      child: Theme(
        data: Get.theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          title: Text(
            title,
            textAlign: TextAlign.right,
            style: Get.textTheme.titleSmall?.copyWith(
              fontSize: FontSize.s16,
              fontWeight: FontWeight.bold,
            ),
          ),
          iconColor: Get.theme.colorScheme.onSurface,
          collapsedIconColor: Get.theme.colorScheme.onSurface,
          trailing: const Icon(Icons.keyboard_arrow_down, size: 32),
          leading: icon,
          controlAffinity: ListTileControlAffinity.leading,
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          childrenPadding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          expandedAlignment: Alignment.topRight,
          children: [
            const Divider(height: 1, thickness: 1),
            16.verticalSpace,
            expandedContent,
          ],
        ),
      ),
    );
  }
}
