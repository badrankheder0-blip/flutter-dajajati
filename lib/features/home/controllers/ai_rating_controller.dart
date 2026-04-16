import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/home/data/params/ai_rate_params.dart';
import 'package:dajajati/features/home/domain/repository/ai_repository.dart';
import 'package:dajajati/features/profile/controllers/profile_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class AiRatingController extends GetxController with ApiHelperMixin {
  final _aiRepo = Get.find<AiRepository>();
  final commentController = TextEditingController();

  final _loading = false.obs;
  final _rate = 3.0.obs;

  bool get loading => _loading.value;

  double get rate => _rate.value;

  set loading(bool value) => _loading.value = value;

  set rate(double value) => _rate.value = value;

  Future<void> rateAi() async {
    await executeApi(
      action: () async {
        loading = true;
        final params = AiRateParams(
          rating: rate.toInt(),
          comment: commentController.text.isNotEmpty
              ? commentController.text
              : null,
        );
        await _aiRepo.rateAi(params: params);
        Get.find<ProfileController>().getMyProfile();
        Get.back(result: true);
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
      after: () => loading = false,
    );
  }

  @override
  void onClose() {
    commentController.dispose();
    _loading.close();
    _rate.close();
    super.onClose();
  }
}
