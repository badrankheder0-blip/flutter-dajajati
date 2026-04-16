import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/address/data/mapper/address_mapper.dart';
import 'package:dajajati/features/address/data/models/address_model.dart';
import 'package:dajajati/features/address/domain/entities/address_entity.dart';
import 'package:dajajati/features/address/domain/repository/address_repository.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:dajajati/ui/configs.dart';
import 'package:get/get.dart';

class MyAddressController extends GetxController with ApiHelperMixin {
  final _addressRepo = Get.find<AddressRepository>();

  final RxBool _loadingGetAddresses = false.obs;
  final RxList<AddressEntity> _myAddresses = <AddressEntity>[].obs;
  final Rx<AddressEntity> _selectdAddress = AddressModel().toDomain().obs;

  bool get loadingGetAddresses => _loadingGetAddresses.value;

  List<AddressEntity> get myAddresses => _myAddresses;

  AddressEntity get selectdAddress => _selectdAddress.value;

  set loadingGetAddresses(bool value) => _loadingGetAddresses.value = value;

  set myAddresses(List<AddressEntity> value) => _myAddresses.value = value;

  set selectdAddress(AddressEntity value) => _selectdAddress.value = value;

  Future<void> getMyAddresses() async {
    await executeApi(
      action: () async {
        loadingGetAddresses = true;
        myAddresses = await _addressRepo.getMyAddress();
        if (myAddresses.isNotEmpty) {
          selectdAddress = myAddresses.first;
        } else {
          selectdAddress = AddressModel().toDomain();
        }
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
      after: () => loadingGetAddresses = false,
    );
  }

  Future<void> deleteAddress(int params) async {
    await executeApi(
      action: () async {
        loadingGetAddresses = true;
        await _addressRepo.deleteAddress(params: params);
        getMyAddresses();
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
      after: () => loadingGetAddresses = false,
    );
  }

  @override
  void onInit() {
    if (Configs.isLogin()) {
      getMyAddresses();
    }
    super.onInit();
  }

  @override
  void onClose() {
    _loadingGetAddresses.close();
    _myAddresses.close();
    _selectdAddress.close();
    super.onClose();
  }
}
