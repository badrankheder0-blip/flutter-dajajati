import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/shared/domain/entities/popup_entity.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_image.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppPopUpDialog extends StatelessWidget {
  final PopupEntity item;

  const AppPopUpDialog({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      constraints: BoxConstraints(maxHeight: .8.h(context)),
      child: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: .min,
              spacing: 24,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    item.title,
                    textAlign: .center,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontSize: FontSize.s20,
                      fontWeight: .w700,
                    ),
                  ),
                ),
                if (item.imageUrl.isNotEmpty)
                  AppImage(
                    image: item.imageUrl,
                    width: 327,
                    height: 200,
                    fit: .cover,
                  ),
                Column(
                  spacing: 8,
                  children: [
                    Text(
                      item.body,
                      textAlign: .center,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s16,
                        fontWeight: .w700,
                      ),
                    ),
                  ],
                ),
                if (item.buttonText.isNotEmpty)
                  ElevatedButton(
                    onPressed: () {
                      Get.back();
                      onTapNotificationPayload(
                        type: item.type,
                        payload: item.data,
                      );
                    },
                    child: Text(item.buttonText),
                  ),
              ],
            ),
          ),
          PositionedDirectional(
            top: 0,
            start: -5,
            child: IconButton(
              icon: const Icon(Icons.close),
              onPressed: Get.back,
            ),
          ),
        ],
      ),
    );
  }
}
