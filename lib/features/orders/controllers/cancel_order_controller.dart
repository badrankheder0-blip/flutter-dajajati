import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/services/order_notification_service.dart';
import 'package:dajajati/features/main/controllers/main_controller.dart';
import 'package:dajajati/features/orders/data/mapper/order_mapper.dart';
import 'package:dajajati/features/orders/data/models/cancel_reasone_model.dart';
import 'package:dajajati/features/orders/domain/entities/cancel_reasone_entity.dart';
import 'package:dajajati/features/orders/domain/repository/order_repository.dart';
import 'package:dajajati/features/orders/ui/widgets/cancel_order_widgets/cancel_order_dialog.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class CancelOrderController extends GetxController with ApiHelperMixin {
  late int id;
  final _orderRepo = Get.find<OrderRepository>();
  final _mainController = Get.find<MainController>();
  final otherController = TextEditingController();

  final RxBool _loadingCancelOrder = false.obs;
  final RxBool _loadingReasons = false.obs;
  final RxList<CancelReasoneEntity> _reasons = <CancelReasoneEntity>[].obs;
  final Rxn<ApiErrorType> _errorReasone = Rxn<ApiErrorType>();
  final Rx<CancelReasoneEntity> _selectedReason = CancelReasoneModel()
      .toDomain()
      .obs;

  bool get loadingCancelOrder => _loadingCancelOrder.value;

  bool get loadingReasons => _loadingReasons.value;

  List<CancelReasoneEntity> get reasons => _reasons;

  ApiErrorType? get errorReasone => _errorReasone.value;

  CancelReasoneEntity get selectedReason => _selectedReason.value;

  set loadingCancelOrder(bool value) => _loadingCancelOrder.value = value;

  set loadingReasons(bool value) => _loadingReasons.value = value;

  set reasons(List<CancelReasoneEntity> value) => _reasons.value = value;

  set errorReasone(ApiErrorType? value) => _errorReasone.value = value;

  set selectedReason(CancelReasoneEntity value) =>
      _selectedReason.value = value;

  Future<void> cancelOrder() async {
    if (loadingCancelOrder) return;
    await executeApi(
      action: () async {
        loadingCancelOrder = true;
        await _orderRepo.cancelOrder(
          params: id,
          reason: selectedReason.id == 'other'
              ? otherController.text
              : selectedReason.label.isEmpty
              ? null
              : selectedReason.label,
        );
        OrderNotificationService.cancel(orderID: id);
        _mainController.getDoneOrders();
        Get.dialog(const CancelOrderDialog(), barrierDismissible: false);
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
      after: () => loadingCancelOrder = false,
    );
  }

  Future<void> getCancelReasons() async {
    await executeApi(
      action: () async {
        loadingReasons = true;
        reasons = await _orderRepo.getCancelReasone();
      },
      errorHandler: (error) => errorReasone = error.type,
      after: () => loadingReasons = false,
    );
  }

  void onChangeSelectedReason(dynamic value) {
    selectedReason = value;
  }

  @override
  void onInit() {
    id = Get.arguments;
    getCancelReasons();
    super.onInit();
  }

  @override
  void onClose() {
    otherController.dispose();
    _loadingCancelOrder.close();
    _loadingReasons.close();
    _reasons.close();
    _errorReasone.close();
    _selectedReason.close();
    super.onClose();
  }
}
