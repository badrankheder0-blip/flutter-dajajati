import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/auth/controllers/login_controller.dart';
import 'package:dajajati/features/auth/ui/widgets/country_picker_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/general_error_widget.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/configs.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom != 0;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                50.verticalSpace,
                SizedBox(
                  width: 207,
                  child: Image.asset(UiAssets.onBoarding(3)),
                ),
                32.verticalSpace,
                Text(
                  AppStrings.login.tr,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                37.verticalSpace,
                Directionality(
                  textDirection: .ltr,
                  child: Obx(
                    () => TextFormField(
                      controller: controller.phoneController,
                      textAlign: .start,
                      onTapOutside: (event) => FocusScope.of(context).unfocus(),
                      textInputAction: .done,
                      keyboardType: .phone,
                      validator: (value) {
                        final validator = FormBuilderValidators.phoneNumber(
                          regex: Configs.phoneReg,
                          errorText: AppStrings.vPhone.tr,
                        );
                        controller.error = validator(value) ?? '';
                        return null;
                      },
                      inputFormatters: [LengthLimitingTextInputFormatter(9)],
                      decoration: InputDecoration(
                        prefixIcon: CountryPickerWidget(
                          flag: controller.flag,
                          countryCode: controller.countryCode,
                          onTap: () => controller.showCountryPicker(context),
                        ),
                        hintText: '00 0000 0000',
                        error: controller.error.isNotEmpty
                            ? GeneralErrorWidget(error: controller.error)
                            : null,
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                Obx(
                  () => ElevatedButton(
                    onPressed: controller.onTapLogin,
                    child: controller.loadingLogin
                        ? const CupertinoActivityIndicator()
                        : Text(AppStrings.login.tr),
                  ),
                ),
                if (!isKeyboardOpen) ...[
                  16.verticalSpace,
                  InkWell(
                    onTap: () => Get.toNamed(AppRoutes.createAccountRoute),
                    child: Text(
                      AppStrings.dontHaveAnAccountRegisterNow.tr,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
