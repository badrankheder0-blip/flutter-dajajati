import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/date_time_extension.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/auth/ui/widgets/country_picker_widget.dart';
import 'package:dajajati/features/profile/controllers/edit_profile_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/general_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/features/shared/ui/widgets/images/user_image.dart';
import 'package:dajajati/ui/configs.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';

class EditUserBottomSheet extends GetView<EditProfileController> {
  const EditUserBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          color: Get.theme.cardColor,
          borderRadius: const .vertical(top: .circular(12)),
        ),
        child: Form(
          key: controller.formKey,
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
            ).add(const .only(bottom: 35)),
            children: [
              Center(
                child: Container(
                  width: 62,
                  height: 4,
                  margin: const .symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: Get.theme.colorScheme.secondary.withAlpha(50),
                    borderRadius: .circular(11),
                  ),
                ),
              ),
              8.verticalSpace,
              Center(
                child: Text(
                  AppStrings.changeMyProfileInformation.tr,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s16,
                    fontWeight: .w500,
                  ),
                ),
              ),
              16.verticalSpace,
              Column(
                children: [
                  UserImage(
                    width: 160,
                    height: 160,
                    padding: 10,
                    genderType: controller.profile.gender,
                    userType: controller.profile.type,
                  ),
                ],
              ),
              24.verticalSpace,
              Directionality(
                textDirection: .ltr,
                child: TextFormField(
                  textAlign: .start,
                  onTapOutside: (event) => FocusScope.of(context).unfocus(),
                  textInputAction: .done,
                  keyboardType: .phone,
                  readOnly: true,
                  decoration: InputDecoration(
                    prefixIcon: CountryPickerWidget(
                      flag: controller.flag,
                      countryCode: controller.profile.countryCode,
                    ),
                    hintText: controller.profile.phoneNumber,
                  ),
                ),
              ),
              24.verticalSpace,
              Obx(
                () => TextFormField(
                  textInputAction: .next,
                  controller: controller.nameController,
                  validator: (value) {
                    final validator = FormBuilderValidators.required(
                      errorText: AppStrings.vRequired.tr,
                    );
                    controller.errorName = validator(value) ?? '';
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: AppStrings.nameRequired.tr,
                    error: controller.errorName.isNotEmpty
                        ? GeneralErrorWidget(error: controller.errorName)
                        : null,
                  ),
                ),
              ),
              24.verticalSpace,
              Obx(
                () => TextFormField(
                  textDirection: .ltr,
                  textInputAction: .next,
                  controller: controller.emailController,
                  validator: (value) {
                    final validator = FormBuilderValidators.email(
                      regex: Configs.emailReg,
                      errorText: AppStrings.vEmail.tr,
                      checkNullOrEmpty: false,
                    );
                    controller.errorEmail = validator(value) ?? '';
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: AppStrings.emailOptional.tr,
                    error: controller.errorEmail.isNotEmpty
                        ? GeneralErrorWidget(error: controller.errorEmail)
                        : null,
                  ),
                ),
              ),
              24.verticalSpace,
              TextFormField(
                readOnly: true,
                decoration: InputDecoration(
                  hintText: DateTime.parse(
                    controller.profile.dateOfBirth,
                  ).formatForApi,
                  suffixIcon: const Padding(
                    padding: EdgeInsets.all(12),
                    child: AppIcon(icon: UiAssets.calendar),
                  ),
                ),
              ),
              16.verticalSpace,
              Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: Obx(
                      () => ElevatedButton(
                        onPressed: controller.editProfile,
                        child: controller.loadingEdit
                            ? const CupertinoActivityIndicator()
                            : Text(AppStrings.generalSave.tr),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: const WidgetStatePropertyAll(
                          Colors.transparent,
                        ),
                        foregroundColor: WidgetStatePropertyAll(
                          Get.theme.colorScheme.onSurface.withAlpha(100),
                        ),
                      ),
                      onPressed: () => Get.back(),
                      child: Text(AppStrings.generalCancel.tr),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
