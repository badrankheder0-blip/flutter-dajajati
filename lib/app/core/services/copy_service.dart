import 'package:bot_toast/bot_toast.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class CopyService {
  static void copyToClipboard({required String text}) {
    Clipboard.setData(ClipboardData(text: text));
    BotToast.showText(
      text: 'Copied to clipboard',
      contentColor: Get.theme.colorScheme.secondary,
      duration: const Duration(seconds: 2),
      textStyle: Get.textTheme.labelSmall!.copyWith(
        fontWeight: .w500,
        fontSize: FontSize.s14,
        color: Get.theme.colorScheme.onPrimary,
      ),
    );
  }
}
