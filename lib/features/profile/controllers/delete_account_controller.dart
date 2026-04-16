import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/main/controllers/main_controller.dart';
import 'package:dajajati/features/profile/controllers/profile_controller.dart';
import 'package:dajajati/features/profile/domain/repository/profile_repository.dart';
import 'package:dajajati/features/profile/ui/widgets/profile_widgets/delete_account_dialog.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:get/get.dart';

class DeleteAccountController extends GetxController with ApiHelperMixin {
  final _profileRepo = Get.find<ProfileRepository>();
  final _profileController = Get.find<ProfileController>();
  final _mainController = Get.find<MainController>();

  final RxBool _loading = false.obs;

  bool get loading => _loading.value;

  set loading(bool value) => _loading.value = value;

  Future<void> deleteAccount() async {
    if (loading) return;
    await executeApi(
      action: () async {
        loading = true;
        await _profileRepo.deleteAccount();
        await Get.dialog(
          const DeleteAccountDialog(),
          barrierDismissible: false,
        );
        _profileController.deleteUserData();
        _mainController.timer?.cancel();
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
      after: () => loading = false,
    );
  }

  @override
  void onClose() {
    _loading.close();
    super.onClose();
  }
}
