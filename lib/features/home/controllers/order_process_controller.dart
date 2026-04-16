import 'package:dajajati/features/address/controllers/my_address_controller.dart';
import 'package:dajajati/features/address/domain/entities/address_entity.dart';
import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:dajajati/features/cart/ui/widgets/cart_widgets/delete_cart_dialog.dart';
import 'package:dajajati/features/home/controllers/home_controller.dart';
import 'package:dajajati/features/home/data/enum/ordering_process.dart';
import 'package:dajajati/features/home/ui/widgets/home_widgets/confirm_receive_order_dialog.dart';
import 'package:get/get.dart';

class OrderProcessController extends GetxController {
  final _homeController = Get.find<HomeController>();
  final _addressController = Get.find<MyAddressController>();
  final _cartController = Get.find<CartController>();

  final Rx<OrderingProcess> _orderProcessValue = OrderingProcess.delivery.obs;

  OrderingProcess get orderProcessValue => _orderProcessValue.value;

  set orderProcessValue(OrderingProcess value) =>
      _orderProcessValue.value = value;

  void onOrderProcessChanged(OrderingProcess process) {
    orderProcessValue = process;
  }

  void onTapConfirm() async {
    if (_cartController.products.isNotEmpty) {
      final result = await Get.dialog(
        DeleteCartDialog(
          onTapConfirm: () {
            Get.back();
            _cartController.clearAllCart();
          },
        ),
      );
      if (result == false) return;
    }
    if (orderProcessValue == OrderingProcess.receive) {
      final value = await Get.dialog(const ConfirmReceiveOrderDialog());
      if (value == true) {
        Get.back();
        _homeController.onOrderProcessChanged(orderProcessValue);
        _cartController.selectedBranch = null;
      } else {
        return;
      }
    } else {
      Get.back();
      _homeController.onOrderProcessChanged(orderProcessValue);
      _cartController.selectedBranch = null;
    }
  }

  List<AddressEntity> get myAddresses => _addressController.myAddresses;

  bool get isLoadingAddress => _addressController.loadingGetAddresses;

  AddressEntity get selectedAddress => _addressController.selectdAddress;

  set selectedAddress(AddressEntity value) =>
      _addressController.selectdAddress = value;

  void onChangeSelectedAddress(AddressEntity? value) {
    selectedAddress = value!;
  }

  @override
  void onInit() {
    orderProcessValue = _homeController.orderProcessValue;
    super.onInit();
  }
}
