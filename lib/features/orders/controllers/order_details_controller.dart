import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/home/data/enum/product_status.dart';
import 'package:dajajati/features/orders/data/mapper/order_mapper.dart';
import 'package:dajajati/features/orders/data/models/order_model.dart';
import 'package:dajajati/features/orders/domain/entities/order_entity.dart';
import 'package:dajajati/features/orders/domain/repository/order_repository.dart';
import 'package:dajajati/features/orders/ui/widgets/order_details_widgets/re_order_dialog.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderDetailsController extends GetxController with ApiHelperMixin {
  late int id;
  final _orderRepo = Get.find<OrderRepository>();

  final RxBool _loadingOrder = false.obs;
  final RxBool _loadingReorder = false.obs;
  final Rx<OrderEntity> _order = OrderModel().toDomain().obs;
  final Rxn<ApiErrorType> _orderError = Rxn<ApiErrorType>();

  bool get loadingOrder => _loadingOrder.value;

  bool get loadingReorder => _loadingReorder.value;

  OrderEntity get order => _order.value;

  ApiErrorType? get orderError => _orderError.value;

  set loadingOrder(bool value) => _loadingOrder.value = value;

  set loadingReorder(bool value) => _loadingReorder.value = value;

  set order(OrderEntity value) => _order.value = value;

  set orderError(ApiErrorType? value) => _orderError.value = value;

  Future<void> getOrder() async {
    await executeApi(
      action: () async {
        loadingOrder = true;
        orderError = null;
        order = await _orderRepo.getOrderByID(params: id);
      },
      errorHandler: (error) => orderError = error.type,
      after: () => loadingOrder = false,
    );
  }

  Future<void> reOrder() async {
    if (loadingReorder) return;
    if (order.items.any(
      (element) => element.product.status == ProductStatus.inActive,
    )) {
      Get.dialog(const ReOrderErrorDialog());
      return;
    }
    await executeApi(
      action: () async {
        loadingReorder = true;
        final checkData = await _orderRepo.checkOrderBeforeReorder(id: id);
        if (checkData.unavailableItems.isNotEmpty) {
          final reason = await Get.dialog(ReOrderDialog(item: checkData));
          if (reason == true) {
            final data = await _orderRepo.reorder(params: id);
            id = data.id;
            await getOrder();
          }
        } else {
          final data = await _orderRepo.reorder(params: id);
          id = data.id;
          await getOrder();
        }
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
      after: () => loadingReorder = false,
    );
  }

  num getTotal() {
    num productsPrice = 0;
    for (var product in order.items) {
      productsPrice += product.product.price * product.quantity;
      for (var option in product.selectedOptions) {
        productsPrice += option.priceModifier * product.quantity;
      }
    }
    return productsPrice;
  }

  @override
  void onInit() {
    id = Get.arguments;
    getOrder();
    super.onInit();
  }

  @override
  void onClose() {
    _loadingOrder.close();
    _loadingReorder.close();
    _order.close();
    _orderError.close();
    super.onClose();
  }
}

class ReOrderErrorDialog extends StatelessWidget {
  const ReOrderErrorDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Stack(
        children: [
          Padding(
            padding: const .symmetric(horizontal: 24, vertical: 24),
            child: Column(
              mainAxisSize: .min,
              spacing: 14,
              children: [
                Text(
                  AppStrings.inActiveProductsDescription.tr,
                  textAlign: .center,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w500,
                    fontSize: FontSize.s16,
                  ),
                ),
                ElevatedButton(
                  onPressed: () => Get.back(result: false),
                  child: Text(AppStrings.ok.tr),
                ),
              ],
            ),
          ),
          PositionedDirectional(
            top: 0,
            start: -5,
            child: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Get.back(result: false),
            ),
          ),
        ],
      ),
    );
  }
}

