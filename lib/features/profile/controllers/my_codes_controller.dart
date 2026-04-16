import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/profile/domain/entities/my_codes_entity.dart';
import 'package:dajajati/features/profile/domain/repository/profile_repository.dart';
import 'package:get/get.dart';

class MyCodesController extends GetxController with ApiHelperMixin {
  final _profileRepo = Get.find<ProfileRepository>();

  final RxBool _loadingCodes = false.obs;
  final RxList<MyCodesEntity> _myCodes = <MyCodesEntity>[].obs;
  final Rxn<ApiErrorType> _errorCodes = Rxn<ApiErrorType>();

  bool get loadingCodes => _loadingCodes.value;

  List<MyCodesEntity> get myCodes => _myCodes;

  ApiErrorType? get errorCodes => _errorCodes.value;

  set loadingCodes(bool value) => _loadingCodes.value = value;

  set myCodes(List<MyCodesEntity> value) => _myCodes.value = value;

  set errorCodes(ApiErrorType? value) => _errorCodes.value = value;

  Future<void> getMyCodes() async {
    await executeApi(
      action: () async {
        loadingCodes = true;
        myCodes = await _profileRepo.getMyCodes();
      },
      errorHandler: (error) => errorCodes = error.type,
      after: () => loadingCodes = false,
    );
  }

  @override
  void onInit() {
    getMyCodes();
    super.onInit();
  }

  @override
  void onClose() {
    _loadingCodes.close();
    _myCodes.close();
    _errorCodes.close();
    super.onClose();
  }
}
