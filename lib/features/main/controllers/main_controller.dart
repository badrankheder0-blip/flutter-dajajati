import 'dart:async';

import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/services/notifications_service.dart';
import 'package:dajajati/app/core/services/order_notification_service.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/home/ui/pages/home_page.dart';
import 'package:dajajati/features/main/ui/widgets/bottom_nav_bar_widget.dart';
import 'package:dajajati/features/offers/ui/pages/offers_page.dart';
import 'package:dajajati/features/orders/data/enum/order_status.dart';
import 'package:dajajati/features/orders/data/enum/order_status_group.dart';
import 'package:dajajati/features/orders/data/params/get_orders_params.dart';
import 'package:dajajati/features/orders/domain/entities/order_entity.dart';
import 'package:dajajati/features/orders/domain/repository/order_repository.dart';
import 'package:dajajati/features/orders/ui/pages/my_orders_page.dart';
import 'package:dajajati/features/profile/ui/pages/profile_page.dart';
import 'package:dajajati/features/search/ui/pages/search_page.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:get/get.dart';

class MainController extends GetxController with ApiHelperMixin {
  final index = 0.obs;
  final backCount = 1.obs;
  final _orderRepo = Get.find<OrderRepository>();
  List<OrderEntity> orders = [];

  Timer? timer;

  // Keep track of orders that already have notifications
  final RxSet<int> _notifiedOrderIds = <int>{}.obs;

  void setIndex(int i) => index.value = i;

  final Rxn<OrderEntity> _currentOrder = Rxn<OrderEntity>();

  OrderEntity? get currentOrder => _currentOrder.value;

  set currentOrder(OrderEntity? value) => _currentOrder.value = value;

  final items = const [
    NavItemData(
      labelKey: AppStrings.home,
      selectedIcon: UiAssets.homeFill,
      icon: UiAssets.home,
    ),
    NavItemData(
      labelKey: AppStrings.search,
      selectedIcon: UiAssets.search,
      icon: UiAssets.search,
    ),
    NavItemData(
      labelKey: AppStrings.offers,
      selectedIcon: UiAssets.offers,
      icon: UiAssets.offers,
    ),
    NavItemData(
      labelKey: AppStrings.myOrders,
      selectedIcon: UiAssets.orders,
      icon: UiAssets.orders,
    ),
    NavItemData(
      labelKey: AppStrings.yourAccount,
      selectedIcon: UiAssets.profile,
      icon: UiAssets.profile,
    ),
  ];

  final pages = [
    const HomePage(),
    const SearchPage(),
    const OffersPage(),
    const MyOrdersPage(),
    const ProfilePage(),
  ];

  Future<void> getDoneOrders() async {
    await executeApi(
      action: () async {
        final data = await _orderRepo.getOrders(
          params: GetOrdersParams(
            page: 1,
            size: 10,
            statusGroup: OrderStatusGroup.all,
          ),
        );

        orders = data.data;

        currentOrder = orders.firstWhereOrNull(
          (element) => element.statusGroup == OrderStatusGroup.current,
        );
        final currentOrders = orders.where(
          (element) => element.statusGroup == OrderStatusGroup.current,
        );
        for (var element in currentOrders) {
          // Only start notification if order id is not already notified
          if (!_notifiedOrderIds.contains(element.id)) {
            OrderNotificationService.show(
              orderID: element.id,
              title: element.isPickup
                  ? element.branch.name
                  : element.userAddress.area,
              title1: '#${element.id}',
              progress: element.status.getProgress,
              isPickup: element.isPickup,
            );

            // Add id to notified list
            _notifiedOrderIds.add(element.id);
          }
        }

        for (var element in orders) {
          if (element.statusGroup != OrderStatusGroup.current) {
            if (currentOrders.isEmpty) {
              OrderNotificationService.cancel(orderID: element.id);
            }
            _notifiedOrderIds.remove(element.id);
          }
        }
      },
    );
  }

  @override
  void onInit() async {
    NotificationsService.updateUserToken();
    getDoneOrders();
    timer = Timer.periodic(const Duration(seconds: 20), (_) {
      getDoneOrders();
    });
    await Future.delayed(2.seconds);
    OrderNotificationService.listenForNotifications();
    final id = await OrderNotificationService.getLaunchOrderId();
    await NotificationsService.onMessageOpenApp();
    if (id != null && id != -1) {
      Get.toNamed(AppRoutes.orderDetailsRoute, arguments: id);
    }
    super.onInit();
  }

  @override
  void onClose() {
    timer?.cancel();
    index.close();
    backCount.close();
    _notifiedOrderIds.close();
    _currentOrder.close();
    super.onClose();
  }
}
