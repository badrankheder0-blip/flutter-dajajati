import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/orders/data/enum/order_status_group.dart';
import 'package:dajajati/features/orders/data/params/get_orders_params.dart';
import 'package:dajajati/features/orders/domain/entities/order_entity.dart';
import 'package:dajajati/features/orders/domain/repository/order_repository.dart';
import 'package:dajajati/features/shared/data/mapper/base_pagination_mapper.dart';
import 'package:dajajati/features/shared/data/models/base_pagination_model.dart';
import 'package:dajajati/features/shared/domain/entities/base_pagination_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyOrdersController extends GetxController with ApiHelperMixin {
  final scrollController = ScrollController();
  final _orderRepo = Get.find<OrderRepository>();
  int orderPage = 1;
  MetaEntity orderMeta = MetaModel().toDomain();

  final RxBool _loadingOrders = false.obs;
  final RxBool _loadingOrdersPagination = false.obs;
  final RxList<OrderEntity> _orders = <OrderEntity>[].obs;
  final Rxn<ApiErrorType> _errorOrders = Rxn<ApiErrorType>();
  final Rx<OrderStatusGroup> _orderState = OrderStatusGroup.all.obs;

  bool get loadingOrders => _loadingOrders.value;

  bool get loadingOrdersPagination => _loadingOrdersPagination.value;

  List<OrderEntity> get orders => _orders;

  ApiErrorType? get errorOrders => _errorOrders.value;

  OrderStatusGroup get orderState => _orderState.value;

  set loadingOrders(bool value) => _loadingOrders.value = value;

  set loadingOrdersPagination(bool value) =>
      _loadingOrdersPagination.value = value;

  set orders(List<OrderEntity> value) => _orders.value = value;

  set errorOrders(ApiErrorType? value) => _errorOrders.value = value;

  set orderState(OrderStatusGroup value) => _orderState.value = value;

  void onOrderStateSelected(OrderStatusGroup value) {
    orderState = value;
    getOrders();
  }

  Future<void> getOrders({bool isPaginate = false}) async {
    await executeApi(
      action: () async {
        if (isPaginate) {
          loadingOrdersPagination = true;
        } else {
          loadingOrders = true;
          orderPage = 1;
          orders.clear();
        }
        errorOrders = null;
        final params = GetOrdersParams(
          page: orderPage,
          size: 10,
          statusGroup: orderState,
        );
        final data = await _orderRepo.getOrders(params: params);
        orders.addAll(data.data);
        orderMeta = data.meta;
        orderPage++;
      },
      errorHandler: (error) => errorOrders = error.type,
      after: () {
        loadingOrders = false;
        loadingOrdersPagination = false;
      },
    );
  }

  @override
  void onInit() {
    scrollController.addListener(() async {
      if (scrollController.offset >=
          scrollController.position.maxScrollExtent - 100) {
        if (orderPage <= orderMeta.totalPages && !loadingOrdersPagination) {
          await getOrders(isPaginate: true);
        }
      }
    });
    getOrders();
    super.onInit();
  }

  @override
  void onClose() {
    scrollController.dispose();
    _loadingOrders.close();
    _loadingOrdersPagination.close();
    _orders.close();
    _errorOrders.close();
    _orderState.close();
    super.onClose();
  }
}
