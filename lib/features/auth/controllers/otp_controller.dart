import 'dart:async';

import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/services/secure_storage_service.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/auth/controllers/auth_controller.dart';
import 'package:dajajati/features/auth/data/params/login_params.dart';
import 'package:dajajati/features/auth/data/params/send_otp_params.dart';
import 'package:dajajati/features/auth/domain/repository/auth_repository.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/success_snack_bar.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OtpController extends GetxController with ApiHelperMixin {
  late String phoneNumber;
  late String countryCode;
  final otpController = TextEditingController();
  final _authRepo = Get.find<AuthRepository>();
  final formKey = GlobalKey<FormState>();
  Timer? timer;
  final _secureServ = Get.find<SecureStorageService>();

  final RxBool _loading = false.obs;
  final RxBool _loadingSendOtp = false.obs;
  final RxString _error = ''.obs;
  final Rx<Duration> _duration = const Duration(minutes: 1).obs;

  bool get loading => _loading.value;

  bool get loadingSendOtp => _loadingSendOtp.value;

  String get error => _error.value;

  Duration get duration => _duration.value;

  set loading(bool value) => _loading.value = value;

  set loadingSendOtp(bool value) => _loadingSendOtp.value = value;

  set error(String value) => _error.value = value;

  set duration(Duration value) => _duration.value = value;

  Future<void> verifyOtp() async {
    if (loading) return;
    if (formKey.currentState!.validate() && error.isEmpty) {
      await executeApi(
        action: () async {
          error = '';
          loading = true;
          final params = LoginParams(
            countryCode: countryCode,
            phoneNumber: phoneNumber,
            otp: otpController.text,
          );
          final data = await _authRepo.login(params: params);
          await _secureServ.setAccessToken(data.accessToken);
          await _secureServ.setRefreshToken(data.refreshToken);
          Get.find<AuthController>().getProfile();
          Get.offAllNamed(AppRoutes.mainRoute);
        },
        errorHandler: (e) => error = e.message ?? '',
        after: () => loading = false,
      );
    }
  }

  Future<void> resendOtp() async {
    await executeApi(
      action: () async {
        stopTimer();
        loadingSendOtp = true;
        final params = SendOtpParams(
          phoneNumber: phoneNumber,
          countryCode: countryCode,
        );
        await _authRepo.sendOtp(params: params);
        showSuccessSnackBar(AppStrings.aNewVerificationCodeHasBeenSent.tr);
        duration = const Duration(minutes: 1);
        startTimer();
      },
      errorHandler: (e) {
        showErrorSnackBar(e.message ?? '');
        duration = 0.seconds;
      },
      after: () => loadingSendOtp = false,
    );
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (duration.inSeconds > 0) {
        duration = Duration(seconds: duration.inSeconds - 1);
      } else {
        stopTimer();
      }
    });
  }

  void stopTimer() {
    timer?.cancel();
  }

  @override
  void onInit() {
    phoneNumber = Get.arguments?['phone'] ?? '';
    countryCode = Get.arguments?['countryCode'] ?? '';
    startTimer();
    resendOtp();
    super.onInit();
  }

  @override
  void onClose() {
    _loading.close();
    _loadingSendOtp.close();
    _error.close();
    _duration.close();
    otpController.dispose();
    stopTimer();
    super.onClose();
  }
}
