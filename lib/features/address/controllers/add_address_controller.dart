import 'dart:developer';

import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/services/locations_services.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/address/data/params/address_params.dart';
import 'package:dajajati/features/address/domain/repository/address_repository.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'my_address_controller.dart';

class AddAddressController extends GetxController with ApiHelperMixin {
  late bool isFromRegister;
  final _addressController = Get.find<MyAddressController>();
  final nameController = TextEditingController();
  final areaController = TextEditingController();
  final streetController = TextEditingController();
  final buildingNumberController = TextEditingController();
  final detailsController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final _addressRepo = Get.find<AddressRepository>();
  final DraggableScrollableController draggableScrollableController =
      DraggableScrollableController();

  late GoogleMapController mapController;

  final Rx<LatLng> _selectedLatLng = const LatLng(33.5138, 36.2765).obs;
  final RxBool _isMoving = false.obs;
  final RxString _errorName = ''.obs;
  final RxString _errorArea = ''.obs;
  final RxString _errorStreet = ''.obs;
  final RxString _errorBuildingNumber = ''.obs;
  final RxString _errorDetails = ''.obs;
  final Rxn<ApiError> _errorLocationPermission = Rxn<ApiError>();
  final RxBool _loadingPermission = false.obs;
  final RxBool _loadingAddApi = false.obs;

  LatLng get selectedLatLng => _selectedLatLng.value;

  bool get isMoving => _isMoving.value;

  String get errorName => _errorName.value;

  String get errorArea => _errorArea.value;

  String get errorStreet => _errorStreet.value;

  String get errorBuildingNumber => _errorBuildingNumber.value;

  String get errorDetails => _errorDetails.value;

  ApiError? get errorLocationPermission => _errorLocationPermission.value;

  bool get loadingPermission => _loadingPermission.value;

  bool get loadingAddApi => _loadingAddApi.value;

  set selectedLatLng(LatLng value) => _selectedLatLng.value = value;

  set isMoving(bool value) => _isMoving.value = value;

  set errorName(String value) => _errorName.value = value;

  set errorArea(String value) => _errorArea.value = value;

  set errorStreet(String value) => _errorStreet.value = value;

  set errorBuildingNumber(String value) => _errorBuildingNumber.value = value;

  set errorDetails(String value) => _errorDetails.value = value;

  set errorLocationPermission(ApiError? value) =>
      _errorLocationPermission.value = value;

  set loadingPermission(bool value) => _loadingPermission.value = value;

  set loadingAddApi(bool value) => _loadingAddApi.value = value;

  void onSubmit() {
    if (isFromRegister) {
      if (checkValidate()) {
        final params = AddressParams(
          name: nameController.text,
          area: areaController.text,
          street: streetController.text,
          buildingNumber: buildingNumberController.text,
          details: detailsController.text,
          latitude: selectedLatLng.latitude,
          longitude: selectedLatLng.longitude,
        );
        Get.back(result: params);
      }
    } else {
      addNewAddress();
    }
  }

  bool checkValidate() {
    return formKey.currentState!.validate() &&
        errorName.isEmpty &&
        errorArea.isEmpty &&
        errorStreet.isEmpty &&
        errorBuildingNumber.isEmpty;
  }

  void onCameraMove(CameraPosition position) {
    isMoving = true;
    selectedLatLng = position.target;
  }

  void onCameraIdle() async {
    isMoving = false;
    areaController.text = await getAddress(selectedLatLng);
    log('Selected: $selectedLatLng');
  }

  Future<String> getAddress(LatLng latLng) async {
    final placemarks = await placemarkFromCoordinates(
      latLng.latitude,
      latLng.longitude,
    );

    final place = placemarks.first;
    return '${place.street}, ${place.locality}, ${place.country}';
  }

  Future<void> getMyLocation() async {
    loadingPermission = true;
    if (errorLocationPermission != null) {
      if (errorLocationPermission!.message ==
          AppStrings.pleaseEnableLocationService) {
        await Geolocator.openLocationSettings();
      } else if (errorLocationPermission!.message ==
          AppStrings.pleaseEnableLocationPermission) {
        await Geolocator.openAppSettings();
      }
    }
    errorLocationPermission = null;
    try {
      final mylocation = await LocationService().getCurrentLocation();
      if (mylocation != null) {
        selectedLatLng = LatLng(mylocation.latitude, mylocation.longitude);
      }
    } on ApiError catch (e) {
      errorLocationPermission = e;
    } finally {
      loadingPermission = false;
    }
  }

  Future<void> addNewAddress() async {
    if (loadingAddApi) return;
    if (checkValidate()) {
      await executeApi(
        action: () async {
          loadingAddApi = true;
          final params = AddressParams(
            name: nameController.text,
            area: areaController.text,
            street: streetController.text,
            buildingNumber: buildingNumberController.text,
            details: detailsController.text,
            latitude: selectedLatLng.latitude,
            longitude: selectedLatLng.longitude,
          );
          await _addressRepo.addNewAddress(params: params);
          Get.until((route) => Get.currentRoute != AppRoutes.addAddressRoute);
          _addressController.getMyAddresses();
        },
        errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
        after: () => loadingAddApi = false,
      );
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    areaController.dispose();
    streetController.dispose();
    buildingNumberController.dispose();
    detailsController.dispose();
    mapController.dispose();
    draggableScrollableController.dispose();
    _selectedLatLng.close();
    _isMoving.close();
    _errorName.close();
    _errorArea.close();
    _errorStreet.close();
    _errorBuildingNumber.close();
    _errorDetails.close();
    _errorLocationPermission.close();
    _loadingPermission.close();
    _loadingAddApi.close();
    super.onClose();
  }

  @override
  void onInit() {
    isFromRegister = Get.arguments?['isFromRegister'] ?? false;
    getMyLocation();
    super.onInit();
  }
}
