import 'package:dajajati/features/address/domain/entities/address_entity.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddressItem extends StatelessWidget {
  final AddressEntity item;
  final void Function() onTapDelete;

  const AddressItem({super.key, required this.item, required this.onTapDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .all(16),
      margin: const .only(bottom: 12),
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        borderRadius: .circular(12),
      ),
      child: Row(
        spacing: 10,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              spacing: 9,
              children: [
                Text(
                  item.name,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w700,
                    fontSize: FontSize.s16,
                  ),
                ),
                Text(
                  item.area,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w700,
                    fontSize: FontSize.s18,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: onTapDelete,
            child: const AppIcon(icon: UiAssets.trash),
          ),
        ],
      ),
    );
  }
}
