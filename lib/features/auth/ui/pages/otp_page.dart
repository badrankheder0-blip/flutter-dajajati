import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/duration_extension.dart';
import 'package:dajajati/features/auth/controllers/otp_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/general_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class OtpPage extends GetView<OtpController> {
  const OtpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pinTheme = PinTheme(
      width: 50,
      height: 50,
      textStyle: Get.textTheme.labelSmall?.copyWith(
        fontWeight: .w600,
        fontSize: FontSize.s20,
        height: 2.1,
      ),
      decoration: BoxDecoration(
        color: Get.theme.inputDecorationTheme.fillColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Get.theme.colorScheme.tertiaryFixed),
      ),
    );

    final isKeyboardOpen = MediaQuery.viewInsetsOf(context).bottom != 0;

    return Scaffold(
      body: SafeArea(
        child: Form(
          key: controller.formKey,
          child: Obx(
            () => Column(
              children: [
                50.verticalSpace,
                GeneralAppBar(title: AppStrings.accountVerification.tr),
                32.verticalSpace,
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      '${AppStrings.theCodeWasSentTo.tr} ',
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s16,
                        fontWeight: .w400,
                      ),
                    ),
                    Flexible(
                      child: Text(
                        controller.countryCode +
                            controller.phoneNumber.replaceRange(2, 6, '****'),
                        textDirection: .ltr,
                        style: Get.textTheme.labelSmall?.copyWith(
                          fontSize: FontSize.s16,
                          fontWeight: .w400,
                        ),
                      ),
                    ),
                  ],
                ),
                32.verticalSpace,
                Directionality(
                  textDirection: .ltr,
                  child: Pinput(
                    length: 6,
                    controller: controller.otpController,
                    autofocus: false,
                    validator: (value) {
                      final validator = FormBuilderValidators.required(
                        errorText: AppStrings.vRequired.tr,
                      );
                      controller.error = validator(value) ?? '';
                      return null;
                    },
                    onTapOutside: (event) => FocusScope.of(context).unfocus(),
                    defaultPinTheme: pinTheme,
                    focusedPinTheme: pinTheme,
                    followingPinTheme: pinTheme,
                    submittedPinTheme: pinTheme,
                    errorPinTheme: pinTheme.copyWith(
                      decoration: pinTheme.decoration?.copyWith(
                        border: Border.all(
                          color: Get.theme.colorScheme.primaryContainer,
                        ),
                      ),
                    ),
                    onCompleted: (value) {
                      controller.verifyOtp();
                    },
                    errorBuilder: (errorText, pin) =>
                        controller.error.isNotEmpty
                        ? GeneralErrorWidget(error: controller.error)
                        : const SizedBox.shrink(),
                    forceErrorState: controller.error.isNotEmpty,
                  ),
                ),
                50.verticalSpace,
                Text(
                  AppStrings.didntReceiveTheCode.tr,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w400,
                    fontSize: FontSize.s14,
                  ),
                ),
                24.verticalSpace,
                if (controller.loadingSendOtp)
                  const CupertinoActivityIndicator()
                else if (controller.duration.inSeconds != 0) ...[
                  Row(
                    mainAxisAlignment: .center,
                    spacing: 16,
                    children: [
                      Text(
                        controller.duration.durationText,
                        style: Get.textTheme.labelSmall?.copyWith(
                          fontWeight: .w400,
                          fontSize: FontSize.s14,
                        ),
                      ),
                      const AppIcon(icon: UiAssets.clock),
                    ],
                  ),
                  24.verticalSpace,
                ] else
                  InkWell(
                    onTap: controller.resendOtp,
                    child: Text(
                      controller.countryCode == '+963'
                          ? AppStrings.resendTheCodeViaSMSTextMessage.tr
                          : AppStrings.resendTheCodeViaWhatsAppMessage.tr,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s16,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.underline,
                        decorationColor: Get.theme.colorScheme.onSurface,
                        decorationThickness: 15,
                      ),
                    ),
                  ),
                const Spacer(),
                ElevatedButton(
                  onPressed: controller.verifyOtp,
                  child: controller.loading
                      ? const CupertinoActivityIndicator()
                      : Text(AppStrings.verification.tr),
                ),
                if (isKeyboardOpen) 10.verticalSpace,
                if (!isKeyboardOpen) ...[
                  24.verticalSpace,
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: AppStrings.backTo.tr,
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontWeight: .w400,
                            fontSize: FontSize.s16,
                          ),
                        ),
                        TextSpan(
                          text: ' ${AppStrings.login.tr}',
                          recognizer: TapGestureRecognizer()
                            ..onTap = () => Get.until(
                              (route) =>
                                  Get.currentRoute == AppRoutes.loginRoute,
                            ),
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontWeight: .w400,
                            fontSize: FontSize.s16,
                            decoration: .underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                  40.verticalSpace,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
