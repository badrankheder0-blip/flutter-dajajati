import 'dart:async';

import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/orders/data/enum/delivery_status.dart';
import 'package:dajajati/features/orders/data/mapper/order_mapper.dart';
import 'package:dajajati/features/orders/data/models/order_model.dart';
import 'package:dajajati/features/orders/domain/entities/order_entity.dart';
import 'package:dajajati/features/orders/domain/repository/order_repository.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TrackOrderController extends GetxController with ApiHelperMixin {
  late int id;
  late GoogleMapController mapController;
  final _orderRepo = Get.find<OrderRepository>();
  Timer? timer;

  final Rxn<ApiError> _errorLocationPermission = Rxn<ApiError>();
  final RxBool _loadingPermission = false.obs;
  final Rx<LatLng> _selectedLatLng = const LatLng(33.5138, 36.2765).obs;
  final Rx<LatLng> _deliveryLocation = const LatLng(33.5138, 36.2765).obs;
  final RxSet<Marker> _markers = <Marker>{}.obs;
  final RxSet<Polyline> _polylines = <Polyline>{}.obs;
  final Rx<OrderEntity> _order = OrderModel().toDomain().obs;
  final RxBool _loadingOrder = false.obs;
  final Rxn<ApiErrorType> _orderError = Rxn<ApiErrorType>();

  ApiError? get errorLocationPermission => _errorLocationPermission.value;

  bool get loadingPermission => _loadingPermission.value;

  LatLng get selectedLatLng => _selectedLatLng.value;

  LatLng get deliveryLocation => _deliveryLocation.value;

  Set<Marker> get markers => _markers;

  Set<Polyline> get polylines => _polylines;

  OrderEntity get order => _order.value;

  bool get loadingOrder => _loadingOrder.value;

  ApiErrorType? get orderError => _orderError.value;

  set errorLocationPermission(ApiError? value) =>
      _errorLocationPermission.value = value;

  set loadingPermission(bool value) => _loadingPermission.value = value;

  set selectedLatLng(LatLng value) => _selectedLatLng.value = value;

  set deliveryLocation(LatLng value) => _deliveryLocation.value = value;

  set markers(Set<Marker> value) => _markers(value);

  set polylines(Set<Polyline> value) => _polylines(value);

  set order(OrderEntity value) => _order(value);

  set loadingOrder(bool value) => _loadingOrder(value);

  set orderError(ApiErrorType? value) => _orderError(value);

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
    selectedLatLng = LatLng(
      double.parse(order.userAddress.latitude),
      double.parse(order.userAddress.longitude),
    );
    markers.add(
      Marker(markerId: const MarkerId('User'), position: selectedLatLng),
    );
    loadingPermission = false;
  }

  Future<void> drawRoute() async {
    if (order.delivery.status != DeliveryStatus.accepted) return;
    final points = await _orderRepo.getRoutePoints(
      origin: selectedLatLng,
      destination: deliveryLocation,
    );

    if (points.isEmpty) return;

    final polyline = Polyline(
      polylineId: const PolylineId('route'),
      points: points,
      width: 5,
      color: Get.theme.colorScheme.primaryContainer,
    );

    polylines.add(polyline);
  }

  Future<void> getDeliveryLocation() async {
    await executeApi(
      action: () async {
        final data = await _orderRepo.getDeliveryLocation(id: order.id);
        if (order.delivery.status != DeliveryStatus.accepted) return;
        deliveryLocation = LatLng(
          data.latitude.toDouble(),
          data.longitude.toDouble(),
        );
        markers.removeWhere((element) => element.markerId.value == 'Delivery');

        if (deliveryLocation.latitude != 0 && deliveryLocation.longitude != 0) {
          markers.add(
            Marker(
              markerId: const MarkerId('Delivery'),
              position: deliveryLocation,
            ),
          );
        }
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
    );
  }

  Future<void> getOrderByID() async {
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

  @override
  void onInit() async {
    id = Get.arguments;
    await getOrderByID();
    await getMyLocation();
    await getDeliveryLocation();
    await drawRoute();
    timer = Timer.periodic(const Duration(seconds: 15), (_) {
      getDeliveryLocation();
    });
    super.onInit();
  }

  @override
  void onClose() {
    mapController.dispose();
    timer?.cancel();
    _errorLocationPermission.close();
    _loadingPermission.close();
    _selectedLatLng.close();
    _deliveryLocation.close();
    _markers.close();
    _polylines.close();
    _order.close();
    _loadingOrder.close();
    _orderError.close();
    super.onClose();
  }
}
