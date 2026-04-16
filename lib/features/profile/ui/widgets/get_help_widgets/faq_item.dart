import 'package:dajajati/features/profile/domain/entities/faqs_entity.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FaqItem extends StatelessWidget {
  final FaqsEntity item;

  const FaqItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(
        item.question,
        style: Get.textTheme.labelSmall?.copyWith(
          fontWeight: .w700,
          fontSize: FontSize.s16,
        ),
      ),
      iconColor: Get.theme.colorScheme.secondary,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(9),
        side: BorderSide(color: Get.theme.colorScheme.tertiaryContainer),
      ),
      collapsedShape: RoundedRectangleBorder(
        borderRadius: .circular(9),
        side: BorderSide(color: Get.theme.colorScheme.tertiaryContainer),
      ),
      tilePadding: const .symmetric(horizontal: 18),
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.0),
          child: Divider(height: 1, thickness: 1),
        ),
        Padding(
          padding: const EdgeInsets.all(18),
          child: Text(
            item.answer,
            style: Get.textTheme.labelSmall?.copyWith(
              fontWeight: .w400,
              fontSize: FontSize.s14,
              color: Get.theme.colorScheme.secondary.withAlpha(125),
            ),
          ),
        ),
      ],
    );
  }
}
