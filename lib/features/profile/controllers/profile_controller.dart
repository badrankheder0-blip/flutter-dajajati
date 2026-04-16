import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/http/dio_client.dart';
import 'package:dajajati/app/core/services/order_notification_service.dart';
import 'package:dajajati/app/core/services/secure_storage_service.dart';
import 'package:dajajati/app/core/services/shared_prefs_service.dart';
import 'package:dajajati/features/auth/controllers/auth_controller.dart';
import 'package:dajajati/features/auth/data/enum/user_type.dart';
import 'package:dajajati/features/auth/data/mapper/auth_mapper.dart';
import 'package:dajajati/features/auth/data/models/user_model.dart';
import 'package:dajajati/features/auth/domain/entities/user_entity.dart';
import 'package:dajajati/features/auth/domain/repository/auth_repository.dart';
import 'package:dajajati/features/main/controllers/main_controller.dart';
import 'package:dajajati/features/profile/data/mapper/profile_mapper.dart';
import 'package:dajajati/features/profile/data/models/referral_model.dart';
import 'package:dajajati/features/profile/data/models/vip_discount_model.dart';
import 'package:dajajati/features/profile/domain/entities/referral_entity.dart';
import 'package:dajajati/features/profile/domain/entities/vip_discount_entity.dart';
import 'package:dajajati/features/profile/domain/repository/profile_repository.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController with ApiHelperMixin {
  final _profileRepo = Get.find<ProfileRepository>();
  final _authRepo = Get.find<AuthRepository>();
  final _mainController = Get.find<MainController>();

  final RxBool _loadingProfile = false.obs;
  final Rx<UserEntity> _profile = UserModel().toDomain().obs;
  final Rxn<ApiErrorType> _errorProfile = Rxn<ApiErrorType>();
  final Rx<num> _balance = 0.obs;
  final Rx<VipDiscountEntity> _vipOffer = VipDiscountModel().toDomain().obs;
  final Rx<ReferralEntity> _referral = ReferralModel().toDomain().obs;

  bool get loadingProfile => _loadingProfile.value;

  UserEntity get profile => _profile.value;

  ApiErrorType? get errorProfile => _errorProfile.value;

  num get balance => _balance.value;

  VipDiscountEntity get vipOffer => _vipOffer.value;

  ReferralEntity get referral => _referral.value;

  set loadingProfile(bool value) => _loadingProfile.value = value;

  set profile(UserEntity value) => _profile.value = value;

  set errorProfile(ApiErrorType? value) => _errorProfile.value = value;

  set balance(num value) => _balance.value = value;

  set vipOffer(VipDiscountEntity value) => _vipOffer.value = value;

  set referral(ReferralEntity value) => _referral.value = value;

  Future<void> getMyProfile() async {
    await executeApi(
      action: () async {
        loadingProfile = true;
        errorProfile = null;
        profile = await _profileRepo.getProfile();
        if (profile.type == UserType.customerVIP) {
          getVipOffer();
        }
      },
      errorHandler: (error) => errorProfile = error.type,
      after: () => loadingProfile = false,
    );
  }

  Future<void> getBalance() async {
    await executeApi(
      action: () async {
        final data = await _profileRepo.getBalacne();
        balance = data.balance;
      },
    );
  }

  Future<void> refreshController() async {
    await getMyProfile();
    await getBalance();
    await getReferral();
  }

  Future<void> logout() async {
    await executeApi(
      action: () async {
        loadingProfile = true;
        await _authRepo.logout();
        deleteUserData();
        Get.offAllNamed(AppRoutes.loginRoute);
      },
      after: () => loadingProfile = false,
    );
  }

  void deleteUserData() {
    for (var element in _mainController.orders) {
      OrderNotificationService.cancel(orderID: element.id);
    }
    Get.find<SecureStorageService>().deleteAccessToken();
    Get.find<SecureStorageService>().deleteRefreshToken();
    Get.find<SharedPrefsService>().deleteUserFromLocal();
    Get.find<DioClient>().removeHeader(kAuthorizationHeader);
    Get.find<AuthController>().user = UserModel().toDomain();
  }

  Future<void> getVipOffer() async {
    await executeApi(
      action: () async {
        vipOffer = await _profileRepo.getVipOffer();
      },
    );
  }

  Future<void> getReferral() async {
    await executeApi(
      action: () async {
        referral = await _profileRepo.getReferral();
      },
    );
  }

  @override
  void onInit() {
    refreshController();
    super.onInit();
  }

  @override
  void onClose() {
    _loadingProfile.close();
    _profile.close();
    _errorProfile.close();
    _balance.close();
    _vipOffer.close();
    _referral.close();
    super.onClose();
  }
}
