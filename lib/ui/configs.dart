import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/date_time_extension.dart';
import 'package:dajajati/features/auth/controllers/auth_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Configs {
  Configs._();

  static final phoneReg = RegExp(r'^9\d{8}$');

  static final emailReg = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  static final internationlPhoneReg = RegExp(r'^[0-9+\-\s]*$');

  static bool get isArabic => Get.locale?.languageCode == 'ar';

  static Future<void> onTapDate(
    BuildContext context, {
    required TextEditingController controller,
    final DateTime? firstDate,
    final DateTime? lastDate,
    final isJustYear = false,
  }) async {
    await showDatePicker(
      builder: (context, child) {
        return Theme(
          data: ThemeData(
            colorScheme: Get.theme.colorScheme.copyWith(
              onPrimary: Get.theme.colorScheme.secondary,
            ),
            datePickerTheme: DatePickerThemeData(
              backgroundColor: Get.theme.cardColor,
              cancelButtonStyle: ButtonStyle(
                foregroundColor: WidgetStatePropertyAll(
                  Get.theme.colorScheme.secondary,
                ),
                textStyle: WidgetStatePropertyAll(
                  Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s14,
                    fontWeight: .w500,
                  ),
                ),
              ),
              confirmButtonStyle: ButtonStyle(
                foregroundColor: WidgetStatePropertyAll(
                  Get.theme.colorScheme.secondary,
                ),
                textStyle: WidgetStatePropertyAll(
                  Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s16,
                    fontWeight: .w600,
                  ),
                ),
              ),
              todayForegroundColor: WidgetStatePropertyAll(
                Get.theme.colorScheme.secondary,
              ),
              dayShape: WidgetStatePropertyAll(
                RoundedRectangleBorder(borderRadius: .circular(2), side: .none),
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: DateTime.now(),
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime.now(),
      cancelText: AppStrings.generalCancel.tr,
      confirmText: AppStrings.generalSave.tr,
      initialDatePickerMode: isJustYear
          ? DatePickerMode.year
          : DatePickerMode.day,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    ).then((value) {
      if (value != null) {
        if (!isJustYear) {
          controller.text = value.formatForApi;
        } else {
          controller.text = value.years;
        }
      }
    });
  }

  static const minTime = TimeOfDay(hour: 12, minute: 0); // 12:00 PM
  static const maxTime = TimeOfDay(
    hour: 23,
    minute: 59,
  ); // 11:59 PM (Flutter can't represent 24:00)

  static Future<void> onTapTime(
    BuildContext context, {
    required TextEditingController controller,
    final bool isAdd = false,
  }) async {
    await showTimePicker(
      context: context,
      cancelText: AppStrings.generalCancel.tr,
      confirmText: AppStrings.generalSave.tr,
      initialTime: minTime,
      switchToInputEntryModeIcon: const Icon(
        Icons.abc,
        color: Colors.transparent,
      ),
      builder: (context, child) {
        return Theme(
          data: ThemeData(
            colorScheme: Get.theme.colorScheme.copyWith(
              onPrimary: Get.theme.colorScheme.secondary,
            ),
            timePickerTheme: TimePickerThemeData(
              backgroundColor: Get.theme.cardColor,
              cancelButtonStyle: ButtonStyle(
                foregroundColor: WidgetStatePropertyAll(
                  Get.theme.colorScheme.secondary,
                ),
                textStyle: WidgetStatePropertyAll(
                  Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s14,
                    fontWeight: .w500,
                  ),
                ),
              ),
              confirmButtonStyle: ButtonStyle(
                foregroundColor: WidgetStatePropertyAll(
                  Get.theme.colorScheme.secondary,
                ),
                textStyle: WidgetStatePropertyAll(
                  Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s16,
                    fontWeight: .w600,
                  ),
                ),
              ),
            ),
          ),
          child: child!,
        );
      },
    ).then((value) {
      if (value != null) {
        if (isAdd) {
          controller.text += ' ${value.formatForApi}';
        } else {
          if (isWithinRange(value)) {
            controller.text = value.formatForApi;
          } else {
            showErrorSnackBar(AppStrings.errorSelectedTime.tr);
          }
        }
      }
    });
  }

  static bool isWithinRange(TimeOfDay time) {
    final minutes = time.hour * 60 + time.minute;

    final minMinutes = minTime.hour * 60 + minTime.minute;
    final maxMinutes = maxTime.hour * 60 + maxTime.minute;

    return minutes >= minMinutes && minutes <= maxMinutes;
  }

  static bool checkFileIsVideo(final String path) {
    return path.split('.').last == 'MP4' || path.split('.').last == 'mp4';
  }

  static bool isLogin() => Get.find<AuthController>().user.id.isNotEmpty;
}
