import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/profile/controllers/join_dajajati_team_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/general_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';

class JoinDajajatiTeamPage extends GetView<JoinDajajatiTeamController> {
  const JoinDajajatiTeamPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: GeneralAppBar(title: AppStrings.joinDajajatiTeam.tr),
        body: controller.loading
            ? const Center(child: LoopingVideo(path: UiAssets.loading))
            : SingleChildScrollView(
                padding: const .symmetric(horizontal: 20, vertical: 36),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    spacing: 16,
                    children: [
                      SizedBox(
                        width: 224,
                        child: Image.asset(UiAssets.onBoarding(3)),
                      ),
                      if (controller.success) ...[
                        30.verticalSpace,
                        Column(
                          spacing: 8,
                          children: [
                            Text(
                              AppStrings.welcomeToDajajatiTitle.tr,
                              style: Get.textTheme.titleSmall?.copyWith(
                                fontSize: FontSize.s16,
                                fontWeight: .w700,
                              ),
                            ),
                            Text(
                              AppStrings.welcomeToDajajatiDescription.tr,
                              textAlign: .center,
                              style: Get.textTheme.titleSmall?.copyWith(
                                fontSize: FontSize.s16,
                                fontWeight: .w400,
                                color: Get.theme.colorScheme.scrim,
                              ),
                            ),
                          ],
                        ),
                      ] else ...[
                        11.verticalSpace,
                        TextFormField(
                          controller: controller.nameController,
                          textInputAction: .next,
                          validator: (value) {
                            final validator = FormBuilderValidators.required(
                              errorText: AppStrings.vRequired.tr,
                            );
                            controller.errorName = validator(value) ?? '';
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: AppStrings.fullName.tr,
                            error: controller.errorName.isNotEmpty
                                ? GeneralErrorWidget(
                                    error: controller.errorName,
                                  )
                                : null,
                          ),
                        ),
                        TextFormField(
                          textInputAction: .next,
                          controller: controller.contactNumberController,
                          keyboardType: .phone,
                          validator: (value) {
                            final validator = FormBuilderValidators.required(
                              errorText: AppStrings.vRequired.tr,
                            );
                            controller.errorContactNumber =
                                validator(value) ?? '';
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: AppStrings.contactNumber.tr,
                            error: controller.errorContactNumber.isNotEmpty
                                ? GeneralErrorWidget(
                                    error: controller.errorContactNumber,
                                  )
                                : null,
                          ),
                        ),
                        TextFormField(
                          textInputAction: .next,
                          controller: controller.governorateController,
                          validator: (value) {
                            final validator = FormBuilderValidators.required(
                              errorText: AppStrings.vRequired.tr,
                            );
                            controller.errorGovernorate =
                                validator(value) ?? '';
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: AppStrings.governorate.tr,
                            error: controller.errorGovernorate.isNotEmpty
                                ? GeneralErrorWidget(
                                    error: controller.errorGovernorate,
                                  )
                                : null,
                          ),
                        ),
                        TextFormField(
                          textInputAction: .next,
                          controller: controller.academicController,
                          validator: (value) {
                            final validator = FormBuilderValidators.required(
                              errorText: AppStrings.vRequired.tr,
                            );
                            controller.errorAcademic = validator(value) ?? '';
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: AppStrings.academicAchievement.tr,
                            error: controller.errorAcademic.isNotEmpty
                                ? GeneralErrorWidget(
                                    error: controller.errorAcademic,
                                  )
                                : null,
                          ),
                        ),
                        TextFormField(
                          textInputAction: .next,
                          controller: controller.jobController,
                          validator: (value) {
                            final validator = FormBuilderValidators.required(
                              errorText: AppStrings.vRequired.tr,
                            );
                            controller.errorJob = validator(value) ?? '';
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: AppStrings.jobTitle.tr,
                            error: controller.errorJob.isNotEmpty
                                ? GeneralErrorWidget(error: controller.errorJob)
                                : null,
                          ),
                        ),
                        TextFormField(
                          textInputAction: .next,
                          controller: controller.experienceController,
                          validator: (value) {
                            final validator = FormBuilderValidators.required(
                              errorText: AppStrings.vRequired.tr,
                            );
                            controller.errorExperience = validator(value) ?? '';
                            return null;
                          },
                          keyboardType: .number,
                          decoration: InputDecoration(
                            hintText: AppStrings.numberOfYearsOfExperience.tr,
                            error: controller.errorExperience.isNotEmpty
                                ? GeneralErrorWidget(
                                    error: controller.errorExperience,
                                  )
                                : null,
                          ),
                        ),
                        TextFormField(
                          maxLines: 5,
                          minLines: 5,
                          controller: controller.aboutController,
                          textInputAction: .done,
                          decoration: InputDecoration(
                            hintText: AppStrings.aboutYou.tr,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
        bottomNavigationBar: controller.success
            ? null
            : SafeArea(
              child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: ElevatedButton(
                    onPressed: controller.joinTeam,
                    child: controller.loading
                        ? const CupertinoActivityIndicator()
                        : Text(AppStrings.submitAMembershipApplication.tr),
                  ),
                ),
            ),
      ),
    );
  }
}
