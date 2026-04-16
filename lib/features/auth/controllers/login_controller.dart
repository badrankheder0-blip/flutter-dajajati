import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/utils/extensions/country_code_extension.dart';

// import 'package:dajajati/features/auth/data/params/login_params.dart';
// import 'package:dajajati/features/auth/domain/repository/auth_repository.dart';
import 'package:dajajati/features/auth/ui/widgets/confirm_number_dialog.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController with ApiHelperMixin {
  final formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();
  final countryPicker = getCountryCodeStyle();

  // final _authRepo = Get.find<AuthRepository>();

  final RxString _flag = 'assets/flags/sy.png'.obs;
  final RxString _countryCode = '+963'.obs;
  final RxBool _loadingLogin = false.obs;
  final RxString _error = ''.obs;

  String get flag => _flag.value;

  String get countryCode => _countryCode.value;

  bool get loadingLogin => _loadingLogin.value;

  String get error => _error.value;

  set flag(String value) => _flag.value = value;

  set countryCode(String value) => _countryCode.value = value;

  set loadingLogin(bool value) => _loadingLogin.value = value;

  set error(String value) => _error.value = value;

  Future<void> showCountryPicker(BuildContext context) async {
    final country = await countryPicker.showPicker(context: context);

    if (country != null) {
      flag = country.flagUri;
      countryCode = country.dialCode;
    }
  }

  Future<void> login() async {
    if (checkValidate()) {
      Get.toNamed(
        AppRoutes.otpRoute,
        arguments: {'phone': phoneController.text, 'countryCode': countryCode},
      );
    }
    // if (loadingLogin) return;
    // if (checkValidate()) {
    //   await executeApi(
    //     action: () async {
    //       errors = '';
    //       loadingLogin = true;
    //       final params = LoginParams(
    //         phoneNumber: countryCode + phoneController.text,
    //         otp: '000000',
    //       );
    //       await _authRepo.login(params: params);
    //       Get.toNamed(
    //         AppRoutes.otpRoute,
    //         arguments: {
    //           'phone': phoneController.text,
    //           'countryCode': countryCode,
    //         },
    //       );
    //     },
    //     errorHandler: (e) {
    //       errors = e.message ?? '';
    //     },
    //     after: () {
    //       loadingLogin = false;
    //     },
    //   );
    // }
  }

  bool checkValidate() => formKey.currentState!.validate() && error.isEmpty;

  void onTapLogin() {
    if (checkValidate()) {
      Get.dialog(
        ConfirmNumberDialog(
          phone: countryCode + phoneController.text,
          onTap: () {
            Get.back();
            login();
          },
        ),
      );
    }
  }

  @override
  void onClose() {
    _flag.close();
    _countryCode.close();
    _loadingLogin.close();
    _error.close();
    phoneController.dispose();
    super.onClose();
  }
}
