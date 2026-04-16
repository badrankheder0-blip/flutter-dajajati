import 'package:dajajati/features/address/controllers/my_address_controller.dart';
import 'package:dajajati/features/address/data/mapper/address_mapper.dart';
import 'package:dajajati/features/address/data/models/address_model.dart';
import 'package:dajajati/features/address/domain/entities/address_entity.dart';
import 'package:dajajati/features/cart/controllers/checkout_controller.dart';
import 'package:get/get.dart';

class ChangeAddressController extends GetxController {
  final _addressController = Get.find<MyAddressController>();
  final _checkoutController = Get.find<CheckoutController>();

  List<AddressEntity> get myAddresses => _addressController.myAddresses;

  bool get isLoadingAddress => _addressController.loadingGetAddresses;

  final Rx<AddressEntity> _selectedAddress = AddressModel().toDomain().obs;

  set selectedAddress(AddressEntity value) => _selectedAddress.value = value;

  AddressEntity get selectedAddress => _selectedAddress.value;

  void onChangeSelectedAddress(AddressEntity? value) {
    selectedAddress = value!;
  }

  void onTapConfirm() {
    _addressController.selectdAddress = selectedAddress;
    Get.back();
    _checkoutController.checkAddress();
  }

  @override
  void onInit() {
    selectedAddress = _addressController.selectdAddress;
    super.onInit();
  }
}
