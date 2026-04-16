import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/auth/controllers/create_account_controller.dart';
import 'package:dajajati/features/auth/data/enum/gender_type.dart';
import 'package:dajajati/features/auth/data/enum/user_type.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/auth/ui/widgets/country_picker_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/general_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/features/shared/ui/widgets/images/user_image.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/configs.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';

class CreateAccountPage extends GetView<CreateAccountController> {
  const CreateAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(
        title: AppStrings.createAccount.tr,
        onTapBack: () {
          if (Get.key.currentState?.canPop() ?? true) {
            Get.back();
          } else {
            Get.offAllNamed(AppRoutes.loginRoute);
          }
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: controller.formKey,
            child: Obx(
              () => Column(
                children: [
                  24.verticalSpace,
                  UserImage(
                    userType: UserType.customer,
                    genderType: controller.genderValue != null
                        ? controller.genderValue!
                        : GenderType.male,
                  ),
                  24.verticalSpace,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      spacing: 24,
                      children: [
                        Directionality(
                          textDirection: .ltr,
                          child: TextFormField(
                            controller: controller.phoneController,
                            textAlign: .start,
                            onTapOutside: (event) =>
                                FocusScope.of(context).unfocus(),
                            textInputAction: .next,
                            keyboardType: .phone,
                            validator: (value) {
                              final validator =
                                  FormBuilderValidators.phoneNumber(
                                    regex: Configs.phoneReg,
                                    errorText: AppStrings.vPhone.tr,
                                  );
                              controller.errorPhone = validator(value) ?? '';
                              return null;
                            },
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(9),
                            ],
                            decoration: InputDecoration(
                              prefixIcon: CountryPickerWidget(
                                flag: controller.flag,
                                countryCode: controller.countryCode,
                                onTap: () =>
                                    controller.showCountryPicker(context),
                              ),
                              hintText: '00 0000 0000',
                              error: controller.errorPhone.isNotEmpty
                                  ? GeneralErrorWidget(
                                      error: controller.errorPhone,
                                    )
                                  : null,
                            ),
                          ),
                        ),
                        TextFormField(
                          controller: controller.emailController,
                          keyboardType: .emailAddress,
                          textInputAction: .next,
                          validator: (value) {
                            final validator = FormBuilderValidators.email(
                              regex: Configs.emailReg,
                              errorText: AppStrings.vEmail.tr,
                              checkNullOrEmpty: false,
                            );
                            controller.errorEmail = validator(value) ?? '';
                            return null;
                          },
                          onTapOutside: (event) =>
                              FocusScope.of(context).unfocus(),
                          decoration: InputDecoration(
                            hintText: AppStrings.emailOptional.tr,
                            hintStyle: Get.textTheme.labelSmall?.copyWith(
                              fontSize: FontSize.s14,
                              fontWeight: FontWeight.w400,
                            ),
                            error: controller.errorEmail.isNotEmpty
                                ? GeneralErrorWidget(
                                    error: controller.errorEmail,
                                  )
                                : null,
                          ),
                        ),
                        TextFormField(
                          controller: controller.nameController,
                          keyboardType: .name,
                          textInputAction: .next,
                          onTapOutside: (event) =>
                              FocusScope.of(context).unfocus(),
                          validator: (value) {
                            final validator = FormBuilderValidators.required(
                              errorText: AppStrings.vRequired.tr,
                            );
                            controller.errorName = validator(value) ?? '';
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: AppStrings.nameRequired.tr,
                            hintStyle: Get.textTheme.labelSmall?.copyWith(
                              fontSize: FontSize.s14,
                              fontWeight: FontWeight.w400,
                            ),
                            error: controller.errorName.isNotEmpty
                                ? GeneralErrorWidget(
                                    error: controller.errorName,
                                  )
                                : null,
                          ),
                        ),
                        InkWell(
                          onTap: () => Configs.onTapDate(
                            context,
                            controller: controller.dateOfBirthController,
                          ),
                          child: AbsorbPointer(
                            child: TextFormField(
                              readOnly: true,
                              controller: controller.dateOfBirthController,
                              showCursor: false,
                              validator: (value) {
                                final validator =
                                    FormBuilderValidators.required(
                                      errorText: AppStrings.vRequired.tr,
                                    );
                                controller.errorDate = validator(value) ?? '';
                                return null;
                              },
                              decoration: InputDecoration(
                                hintText: AppStrings.dateRequired.tr,
                                suffixIcon: const Padding(
                                  padding: EdgeInsetsGeometry.all(12),
                                  child: AppIcon(icon: UiAssets.calendar),
                                ),
                                error: controller.errorDate.isNotEmpty
                                    ? GeneralErrorWidget(
                                        error: controller.errorDate,
                                      )
                                    : null,
                              ),
                            ),
                          ),
                        ),
                        DropdownButtonFormField2(
                          items: controller.genderItems,
                          value: controller.genderValue,
                          onChanged: controller.onChangedGender,
                          validator: (value) {
                            final validator = FormBuilderValidators.required(
                              errorText: AppStrings.vRequired.tr,
                            );
                            controller.errorGender = validator(value) ?? '';
                            return null;
                          },
                          customButton: Obx(
                            () => Padding(
                              padding: const EdgeInsetsDirectional.symmetric(
                                horizontal: 16,
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    controller.genderValue?.name.tr ??
                                        AppStrings.genderRequired.tr,
                                    style: controller.genderValue != null
                                        ? Get.theme.textTheme.labelSmall
                                              ?.copyWith(
                                                fontSize: FontSize.s16,
                                                fontWeight: .w500,
                                              )
                                        : Get
                                              .theme
                                              .inputDecorationTheme
                                              .hintStyle,
                                  ),
                                  const Spacer(),
                                  Icon(
                                    Icons.keyboard_arrow_down,
                                    color: Get.theme.colorScheme.onSurface,
                                    size: 26,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsetsDirectional.all(0),
                            error: controller.errorGender.isNotEmpty
                                ? GeneralErrorWidget(
                                    error: controller.errorGender,
                                  )
                                : null,
                          ),
                        ),
                        InkWell(
                          onTap: controller.onTapAddress,
                          child: AbsorbPointer(
                            child: TextFormField(
                              keyboardType: .none,
                              textInputAction: .done,
                              controller: controller.locationController,
                              validator: (value) {
                                final validator =
                                    FormBuilderValidators.required(
                                      errorText: AppStrings.vRequired.tr,
                                    );
                                controller.errorAddress =
                                    validator(value) ?? '';
                                return null;
                              },
                              onTapOutside: (event) =>
                                  FocusScope.of(context).unfocus(),
                              showCursor: false,
                              decoration: InputDecoration(
                                hintText: AppStrings.addressRequired.tr,
                                suffixIcon: const Padding(
                                  padding: EdgeInsetsGeometry.all(12),
                                  child: AppIcon(icon: UiAssets.point),
                                ),
                                error: controller.errorAddress.isNotEmpty
                                    ? GeneralErrorWidget(
                                        error: controller.errorAddress,
                                      )
                                    : null,
                              ),
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () =>
                              Get.toNamed(AppRoutes.inviteFriendCodeRoute),
                          child: controller.loadingRegister
                              ? const CupertinoActivityIndicator()
                              : Text(AppStrings.confirm.tr),
                        ),
                      ],
                    ),
                  ),
                  50.verticalSpace,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
