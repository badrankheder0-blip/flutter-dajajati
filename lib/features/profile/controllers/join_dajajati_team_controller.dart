import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/profile/data/params/join_dajajati_params.dart';
import 'package:dajajati/features/profile/domain/repository/profile_repository.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JoinDajajatiTeamController extends GetxController with ApiHelperMixin {
  final _profileRepo = Get.find<ProfileRepository>();
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final contactNumberController = TextEditingController();
  final governorateController = TextEditingController();
  final academicController = TextEditingController();
  final jobController = TextEditingController();
  final experienceController = TextEditingController();
  final aboutController = TextEditingController();

  final _errorName = ''.obs;
  final _errorContactNumber = ''.obs;
  final _errorGovernorate = ''.obs;
  final _errorAcademic = ''.obs;
  final _errorJob = ''.obs;
  final _errorExperience = ''.obs;
  final _loading = false.obs;
  final _success = false.obs;

  String get errorName => _errorName.value;

  String get errorContactNumber => _errorContactNumber.value;

  String get errorGovernorate => _errorGovernorate.value;

  String get errorAcademic => _errorAcademic.value;

  String get errorJob => _errorJob.value;

  String get errorExperience => _errorExperience.value;

  bool get loading => _loading.value;

  bool get success => _success.value;

  set errorName(String value) => _errorName.value = value;

  set errorContactNumber(String value) => _errorContactNumber.value = value;

  set errorGovernorate(String value) => _errorGovernorate.value = value;

  set errorAcademic(String value) => _errorAcademic.value = value;

  set errorJob(String value) => _errorJob.value = value;

  set errorExperience(String value) => _errorExperience.value = value;

  set loading(bool value) => _loading.value = value;

  set success(bool value) => _success.value = value;

  Future<void> clearAllErrors() async {
    errorExperience = '';
    errorJob = '';
    errorName = '';
    errorAcademic = '';
    errorGovernorate = '';
    errorContactNumber = '';
  }

  Future<void> joinTeam() async {
    if (loading) return;
    if (checkValidate()) {
      await executeApi(
        action: () async {
          loading = true;
          final params = JoinDajajatiParams(
            fullName: nameController.text,
            currentPosition: jobController.text,
            phoneNumber: contactNumberController.text,
            state: governorateController.text,
            education: academicController.text,
            experienceYears: experienceController.text,
            describeYourself: aboutController.text.isNotEmpty
                ? aboutController.text
                : null,
          );
          clearAllErrors();
          await _profileRepo.joinDajajatiTeam(params: params);
          success = true;
        },
        errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
        after: () => loading = false,
      );
    }
  }

  bool checkValidate() {
    return formKey.currentState!.validate() &&
        errorContactNumber.isEmpty &&
        errorGovernorate.isEmpty &&
        errorAcademic.isEmpty &&
        errorName.isEmpty &&
        errorJob.isEmpty &&
        errorExperience.isEmpty;
  }

  @override
  void onClose() {
    nameController.dispose();
    contactNumberController.dispose();
    governorateController.dispose();
    academicController.dispose();
    jobController.dispose();
    experienceController.dispose();
    aboutController.dispose();
    _errorName.close();
    _errorContactNumber.close();
    _errorGovernorate.close();
    _errorAcademic.close();
    _errorJob.close();
    _errorExperience.close();
    _loading.close();
    _success.close();
    super.onClose();
  }
}
