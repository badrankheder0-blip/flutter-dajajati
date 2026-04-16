import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/orders/domain/entities/reorder_check_entity.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_image.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReOrderDialog extends StatelessWidget {
  final ReorderCheckEntity item;

  const ReOrderDialog({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      constraints: BoxConstraints(maxHeight: .8.h(context)),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: .min,
              spacing: 16,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    AppStrings.theseItemsAreCurrentlyUnavailable.tr,
                    textAlign: .center,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontSize: FontSize.s20,
                      fontWeight: .w700,
                    ),
                  ),
                ),
                Text(
                  AppStrings.doYouWantToReorderWithoutTheUnavailableItems.tr,
                  textAlign: .center,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s16,
                    fontWeight: .w400,
                    color: Get.theme.colorScheme.scrim,
                  ),
                ),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final data = item.unavailableItems[index];
                      return Row(
                        spacing: 12,
                        children: [
                          AppImage(
                            image: data.productImageUrl,
                            width: 75,
                            height: 75,
                            fit: .cover,
                            radius: 8,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: .start,
                              spacing: 8,
                              children: [
                                Text(
                                  data.productName,
                                  style: Get.textTheme.labelSmall?.copyWith(
                                    fontWeight: .w500,
                                    fontSize: FontSize.s12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) => 10.verticalSpace,
                    itemCount: item.unavailableItems.length,
                  ),
                ),
                Padding(
                  padding: const .symmetric(horizontal: 8),
                  child: ElevatedButton(
                    onPressed: () {
                      Get.back(result: true);
                    },
                    child: Text(AppStrings.reOrder.tr),
                  ),
                ),
                Padding(
                  padding: const .symmetric(horizontal: 8),
                  child: OutlinedButton(
                    onPressed: () => Get.back(result: false),
                    child: Text(AppStrings.generalCancel.tr),
                  ),
                ),
              ],
            ),
          ),
          PositionedDirectional(
            top: 0,
            start: -5,
            child: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Get.back(result: false),
            ),
          ),
        ],
      ),
    );
  }
}
