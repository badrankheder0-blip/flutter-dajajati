import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ApiErrorWidget extends StatelessWidget {
  final ApiErrorType type;

  const ApiErrorWidget({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: .center,
          spacing: 14,
          children: [
            Image.asset(getErrorImage(type), width: 220),
            Text(
              getErrorTitle(type).tr,
              textAlign: .center,
              style: Get.textTheme.titleSmall?.copyWith(
                fontWeight: .w500,
                fontSize: FontSize.s24,
              ),
            ),
            Text(
              getErrorDescription(type).tr,
              textAlign: .center,
              style: Get.textTheme.titleSmall?.copyWith(
                fontWeight: .w400,
                fontSize: FontSize.s16,
                color: Get.theme.colorScheme.onTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String getErrorImage(ApiErrorType type) {
    switch (type) {
      case ApiErrorType.network:
        return UiAssets.noInternet;
      case ApiErrorType.notFound:
        return UiAssets.notFound;
      case ApiErrorType.internalServer:
        return UiAssets.serverError;
      default:
        return UiAssets.unknownError;
    }
  }

  String getErrorTitle(ApiErrorType type) {
    switch (type) {
      case ApiErrorType.network:
        return AppStrings.errorsConnection;
      case ApiErrorType.notFound:
        return AppStrings.errorsNotFound;
      case ApiErrorType.internalServer:
        return AppStrings.errorsServer;
      default:
        return AppStrings.errorsUnknown;
    }
  }

  String getErrorDescription(ApiErrorType type) {
    switch (type) {
      case ApiErrorType.network:
        return AppStrings.errorsConnectionDesc;
      case ApiErrorType.notFound:
        return AppStrings.errorsNotFoundDesc;
      case ApiErrorType.internalServer:
        return AppStrings.errorsServerDesc;
      default:
        return AppStrings.errorsUnknownDesc;
    }
  }
}
