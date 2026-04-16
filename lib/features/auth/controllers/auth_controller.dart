import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/services/secure_storage_service.dart';
import 'package:dajajati/app/core/services/shared_prefs_service.dart';
import 'package:dajajati/features/address/controllers/my_address_controller.dart';
import 'package:dajajati/features/auth/data/mapper/auth_mapper.dart';
import 'package:dajajati/features/auth/data/models/user_model.dart';
import 'package:dajajati/features/auth/data/params/refresh_token_params.dart';
import 'package:dajajati/features/auth/domain/entities/user_entity.dart';
import 'package:dajajati/features/auth/domain/repository/auth_repository.dart';
import 'package:get/get.dart';

class AuthController extends GetxController with ApiHelperMixin {
  final _sharedPref = Get.find<SharedPrefsService>();
  final _authRepo = Get.find<AuthRepository>();

  final Rx<UserEntity> _user = UserModel().toDomain().obs;

  UserEntity get user => _user.value;

  set user(UserEntity value) => _user.value = value;

  Future<void> refreshAuthToken() async {
    final storage = Get.find<SecureStorageService>();

    final refreshToken = await storage.getRefreshToken();
    if (refreshToken != null) {
      await executeApi(
        action: () async {
          final data = await _authRepo.refreshToken(
            params: RefreshTokenParams(refreshToken: refreshToken),
          );
          await storage.setAccessToken(data.accessToken);
          await storage.setRefreshToken(data.refreshToken);
          await getProfile();
        },
      );
    }
  }

  Future<void> getProfile() async {
    await executeApi(
      action: () async {
        user = await _authRepo.authMe();
        _sharedPref.setUserToLocal(user);
        Get.find<MyAddressController>().getMyAddresses();
      },
    );
  }

  @override
  void onClose() {
    _user.close();
    super.onClose();
  }
}
