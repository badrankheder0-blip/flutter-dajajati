import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/utils/extensions/country_code_extension.dart';
import 'package:dajajati/features/address/data/params/address_params.dart';
import 'package:dajajati/features/auth/data/enum/gender_type.dart';
import 'package:dajajati/features/auth/data/params/register_params.dart';
import 'package:dajajati/features/auth/domain/repository/auth_repository.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateAccountController extends GetxController with ApiHelperMixin {
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final locationController = TextEditingController();
  final referralCodeController = TextEditingController();
  final countryPicker = getCountryCodeStyle();
  final formKey = GlobalKey<FormState>();
  final _authRepo = Get.find<AuthRepository>();
  AddressParams? addressParams;

  final RxString _flag = 'assets/flags/sy.png'.obs;
  final RxString _countryCode = '+963'.obs;
  final Rxn<GenderType> _genderValue = Rxn<GenderType>();
  final RxString _errorPhone = ''.obs;
  final RxString _errorEmail = ''.obs;
  final RxString _errorName = ''.obs;
  final RxString _errorDate = ''.obs;
  final RxString _errorGender = ''.obs;
  final RxString _errorAddress = ''.obs;
  final RxBool _loadingRegister = false.obs;

  String get flag => _flag.value;

  String get countryCode => _countryCode.value;

  GenderType? get genderValue => _genderValue.value;

  String get errorPhone => _errorPhone.value;

  String get errorEmail => _errorEmail.value;

  String get errorName => _errorName.value;

  String get errorDate => _errorDate.value;

  String get errorGender => _errorGender.value;

  String get errorAddress => _errorAddress.value;

  bool get loadingRegister => _loadingRegister.value;

  set errorPhone(String value) => _errorPhone.value = value;

  set errorEmail(String value) => _errorEmail.value = value;

  set errorName(String value) => _errorName.value = value;

  set errorDate(String value) => _errorDate.value = value;

  set errorGender(String value) => _errorGender.value = value;

  set errorAddress(String value) => _errorAddress.value = value;

  set flag(String value) => _flag.value = value;

  set countryCode(String value) => _countryCode.value = value;

  set genderValue(GenderType? value) => _genderValue.value = value;

  set loadingRegister(bool value) => _loadingRegister.value = value;

  List<DropdownMenuItem<GenderType>> get genderItems => GenderType.values
      .map(
        (e) => DropdownMenuItem<GenderType>(value: e, child: Text(e.name.tr)),
      )
      .toList();

  Future<void> showCountryPicker(BuildContext context) async {
    final country = await countryPicker.showPicker(context: context);

    if (country != null) {
      flag = country.flagUri;
      countryCode = country.dialCode;
    }
  }

  void onChangedGender(GenderType? value) {
    genderValue = value;
  }

  Future<void> clearAllErrors() async {
    errorPhone = '';
    errorEmail = '';
    errorName = '';
    errorDate = '';
    errorGender = '';
    errorAddress = '';
  }

  Future<void> register() async {
    if (loadingRegister) return;
    if (checkValidate()) {
      await executeApi(
        action: () async {
          clearAllErrors();
          loadingRegister = true;
          final params = RegisterParams(
            name: nameController.text,
            countryCode: countryCode,
            phoneNumber: phoneController.text,
            dateOfBirth: dateOfBirthController.text,
            gender: genderValue!,
            email: emailController.text.isNotEmpty
                ? emailController.text
                : null,
            address: addressParams!,
            referralCode: referralCodeController.text.isNotEmpty
                ? referralCodeController.text
                : null,
          );
          await _authRepo.register(params);
          Get.toNamed(
            AppRoutes.otpRoute,
            arguments: {
              'phone': phoneController.text,
              'countryCode': countryCode,
            },
          );
        },
        errorHandler: (error) {
          showErrorSnackBar(error.message ?? '');
        },
        after: () {
          loadingRegister = false;
        },
      );
    }
  }

  Future<void> onTapAddress() async {
    final result = await Get.toNamed(
      AppRoutes.addAddressRoute,
      arguments: {'isFromRegister': true},
    );
    if (result != null) {
      addressParams = result as AddressParams;
      if (addressParams != null) {
        locationController.text = addressParams!.area;
      }
    }
  }

  bool checkValidate() {
    return formKey.currentState!.validate() &&
        errorAddress.isEmpty &&
        errorGender.isEmpty &&
        errorDate.isEmpty &&
        errorName.isEmpty &&
        errorPhone.isEmpty &&
        errorEmail.isEmpty;
  }

  @override
  void onClose() {
    phoneController.dispose();
    emailController.dispose();
    nameController.dispose();
    dateOfBirthController.dispose();
    locationController.dispose();
    referralCodeController.dispose();
    _flag.close();
    _countryCode.close();
    _genderValue.close();
    _errorPhone.close();
    _errorEmail.close();
    _errorName.close();
    _errorDate.close();
    _errorGender.close();
    _errorAddress.close();
    _loadingRegister.close();
    super.onClose();
  }
}
