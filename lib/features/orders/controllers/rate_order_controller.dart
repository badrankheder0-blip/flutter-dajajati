import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/orders/controllers/order_details_controller.dart';
import 'package:dajajati/features/orders/data/params/rate_order_params.dart';
import 'package:dajajati/features/orders/domain/repository/order_repository.dart';
import 'package:dajajati/features/orders/ui/widgets/rate_order_widgets/thanks_for_rate_dialog.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class RateOrderController extends GetxController with ApiHelperMixin {
  late int orderId;
  final _orderRepo = Get.find<OrderRepository>();
  final orderController = Get.find<OrderDetailsController>();
  final commentController = TextEditingController();

  final _mealRating = 3.0.obs;
  final _deliveryRating = 3.0.obs;
  final _loadingRate = false.obs;

  double get mealRating => _mealRating.value;

  double get deliveryRating => _deliveryRating.value;

  bool get loadingRate => _loadingRate.value;

  set mealRating(double value) => _mealRating.value = value;

  set deliveryRating(double value) => _deliveryRating.value = value;

  set loadingRate(bool value) => _loadingRate.value = value;

  Future<void> rateOrder() async {
    await executeApi(
      action: () async {
        loadingRate = true;
        final params = RateOrderParams(
          mealRating: mealRating.toInt(),
          deliveryRating: deliveryRating.toInt(),
          comment: commentController.text.isNotEmpty
              ? commentController.text
              : null,
        );
        await _orderRepo.rateOrder(params: params, orderId: orderId);
        await Get.dialog(const ThanksForRateDialog());
        Get.find<OrderDetailsController>().getOrder();
        Get.until((route) => Get.currentRoute != AppRoutes.rateOrderRoute);
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
      after: () => loadingRate = false,
    );
  }

  @override
  void onInit() {
    orderId = Get.arguments;
    super.onInit();
  }

  @override
  void onClose() {
    commentController.dispose();
    _mealRating.close();
    _deliveryRating.close();
    _loadingRate.close();
    super.onClose();
  }
}
