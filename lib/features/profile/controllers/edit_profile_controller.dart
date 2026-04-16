import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/utils/extensions/country_code_extension.dart';
import 'package:dajajati/features/auth/domain/entities/user_entity.dart';
import 'package:dajajati/features/profile/controllers/profile_controller.dart';
import 'package:dajajati/features/profile/data/params/edit_profile_params.dart';
import 'package:dajajati/features/profile/domain/repository/profile_repository.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileController extends GetxController with ApiHelperMixin {
  final formKey = GlobalKey<FormState>();
  final _profileRepo = Get.find<ProfileRepository>();
  final _profileController = Get.find<ProfileController>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final countryPicker = getCountryCodeStyle();
  late UserEntity profile;

  final RxString _flag = ''.obs;
  final RxBool _loadingEdit = false.obs;
  final RxString _errorEmail = ''.obs;
  final RxString _errorName = ''.obs;

  String get flag => _flag.value;

  bool get loadingEdit => _loadingEdit.value;

  String get errorEmail => _errorEmail.value;

  String get errorName => _errorName.value;

  set flag(String value) => _flag.value = value;

  set loadingEdit(bool value) => _loadingEdit.value = value;

  set errorEmail(String value) => _errorEmail.value = value;

  set errorName(String value) => _errorName.value = value;

  void getFlagFromCountryCode() {
    final country = countryPicker.countryCodes.firstWhereOrNull(
      (element) => element.dialCode == profile.countryCode,
    );
    if (country != null) {
      flag = country.flagUri;
    }
  }

  Future<void> editProfile() async {
    if (loadingEdit) return;
    if (formKey.currentState!.validate() &&
        errorEmail.isEmpty &&
        errorName.isEmpty) {
      await executeApi(
        action: () async {
          loadingEdit = true;
          final params = EditProfileParams(
            name: nameController.text,
            email: emailController.text.isNotEmpty
                ? emailController.text
                : null,
          );
          profile = await _profileRepo.editProfile(params: params);
          _profileController.getMyProfile();
          Get.back();
        },
        errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
        after: () => loadingEdit = false,
      );
    }
  }

  @override
  void onInit() {
    profile = _profileController.profile;
    getFlagFromCountryCode();
    nameController.text = profile.name;
    emailController.text = profile.email;
    super.onInit();
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    _flag.close();
    _loadingEdit.close();
    _errorEmail.close();
    _errorName.close();
    super.onClose();
  }
}
