import 'package:dajajati/app/core/services/shared_prefs_service.dart';
import 'package:dajajati/features/auth/controllers/auth_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/gif/splash_gif_widget.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final _sharedPref = Get.find<SharedPrefsService>();
  final _authController = Get.find<AuthController>();
  final RxBool _loading = false.obs;
  final RxBool _isGifEnd = false.obs;
  late Worker worker;

  @override
  void initState() {
    initWorker();
    getData();
    super.initState();
  }

  void initWorker() {
    worker = everAll([_loading, _isGifEnd], (_) {
      if (!_loading.value && _isGifEnd.value) {
        goToNextRoute();
      }
    });
  }

  Future<void> getData() async {
    _loading(true);
    await _authController.getProfile();
    _loading(false);
  }

  void onGifFinish() {
    _isGifEnd(true);
  }

  @override
  Widget build(BuildContext context) {
    return SplashGifWidget(
      assetPath: UiAssets.splashAnimation,
      onFinished: onGifFinish,
      fit: BoxFit.cover,
    );
  }

  Future<void> goToNextRoute() async {
    await Future.delayed(2.seconds);
    if (_sharedPref.getCurrentSkipValue() == null) {
      Get.offAllNamed(AppRoutes.welcomeRoute);
    } else {
      if (_sharedPref.getCurrentSkipBoardingValue() == null) {
        Get.offAllNamed(AppRoutes.onBoardingRoute);
      } else {
        if (_authController.user.id.isNotEmpty) {
          Get.offAllNamed(AppRoutes.mainRoute);
        } else {
          Get.offAllNamed(AppRoutes.loginRoute);
        }
      }
    }
  }

  @override
  void dispose() {
    worker.dispose();
    super.dispose();
  }
}
