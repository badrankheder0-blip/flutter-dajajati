import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/profile/data/mapper/profile_mapper.dart';
import 'package:dajajati/features/profile/data/models/terms_and_condition_model.dart';
import 'package:dajajati/features/profile/domain/entities/terms_and_condition_entity.dart';
import 'package:dajajati/features/profile/domain/repository/profile_repository.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PrivacyPolicyPage extends StatefulWidget {
  const PrivacyPolicyPage({super.key});

  @override
  State<PrivacyPolicyPage> createState() => _PrivacyPolicyPageState();
}

class _PrivacyPolicyPageState extends State<PrivacyPolicyPage>
    with ApiHelperMixin {
  final _profileRepo = Get.find<ProfileRepository>();
  final RxBool _loading = false.obs;
  final Rxn<ApiErrorType> _errorPrivacy = Rxn<ApiErrorType>();
  TermsAndConditionEntity _terms = TermsAndConditionModel().toDomain();

  Future<void> getTerms() async {
    await executeApi(
      action: () async {
        _loading.value = true;
        _terms = await _profileRepo.getTerms();
      },
      errorHandler: (error) => _errorPrivacy.value = error.type,
      after: () => _loading.value = false,
    );
  }

  @override
  void initState() {
    getTerms();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.privacyPolicy.tr),
      body: Padding(
        padding: const .all(24),
        child: RefreshIndicator(
          onRefresh: getTerms,
          child: Obx(
            () => CustomScrollView(
              slivers: [
                if (_loading.value)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: LoopingVideo(path: UiAssets.loading),
                  )
                else if (_errorPrivacy.value != null)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: ApiErrorWidget(type: _errorPrivacy.value!),
                  )
                else
                  Column(
                    spacing: 8,
                    children: [
                      Text(
                        _terms.title,
                        style: Get.textTheme.titleSmall?.copyWith(
                          fontWeight: .w700,
                          fontSize: FontSize.s18,
                        ),
                      ),
                      Text(
                        _terms.content,
                        style: Get.textTheme.titleSmall?.copyWith(
                          fontWeight: .w400,
                          fontSize: FontSize.s14,
                        ),
                      ),
                    ],
                  ).toSliver,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
