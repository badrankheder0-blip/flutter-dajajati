import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/home/domain/entities/point_progress_entity.dart';
import 'package:dajajati/features/home/domain/entities/point_store_entity.dart';
import 'package:dajajati/features/home/domain/repository/points_repository.dart';
import 'package:dajajati/features/home/ui/widgets/point_store/replaced_code_bottom_sheet.dart';
import 'package:dajajati/features/profile/controllers/profile_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:get/get.dart';

import 'home_controller.dart';

class PointStoreController extends GetxController with ApiHelperMixin {
  final _homeController = Get.find<HomeController>();
  final _profileController = Get.find<ProfileController>();
  final _pointsRepo = Get.find<PointsRepository>();

  final RxBool _loadingStore = false.obs;
  final RxBool _loadingRedeemCode = false.obs;
  final RxList<PointStoreEntity> _pointStore = <PointStoreEntity>[].obs;
  final Rxn<ApiErrorType> _errorStore = Rxn<ApiErrorType>();

  bool get loadingStore => _loadingStore.value;

  bool get loadingRedeemCode => _loadingRedeemCode.value;

  List<PointStoreEntity> get pointStore => _pointStore;

  ApiErrorType? get errorStore => _errorStore.value;

  PointProgressEntity get progress => _homeController.progress;

  set loadingStore(bool value) => _loadingStore.value = value;

  set loadingRedeemCode(bool value) => _loadingRedeemCode.value = value;

  set pointStore(List<PointStoreEntity> value) => _pointStore.value = value;

  set errorStore(ApiErrorType? value) => _errorStore.value = value;

  Future<void> getPointsStore() async {
    await executeApi(
      action: () async {
        loadingStore = true;
        errorStore = null;
        pointStore = await _pointsRepo.getPointStores();
      },
      errorHandler: (error) => errorStore = error.type,
      after: () => loadingStore = false,
    );
  }

  Future<void> redeemCode(int id) async {
    await executeApi(
      action: () async {
        loadingRedeemCode = true;
        final data = await _pointsRepo.redeemCode(id: id);
        await Get.bottomSheet(
          ReplacedCodeBottomSheet(code: data.code),
          isDismissible: false,
          enableDrag: false,
          isScrollControlled: true,
          barrierColor: Get.theme.colorScheme.secondary.withAlpha(100),
        );
        refreshStore();
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
      after: () => loadingRedeemCode = false,
    );
  }

  Future<void> refreshStore() async {
    _homeController.getPointProgress();
    _profileController.getBalance();
    getPointsStore();
  }

  @override
  void onInit() {
    refreshStore();
    super.onInit();
  }

  @override
  void onClose() {
    _loadingStore.close();
    _loadingRedeemCode.close();
    _pointStore.close();
    _errorStore.close();
    super.onClose();
  }
}
