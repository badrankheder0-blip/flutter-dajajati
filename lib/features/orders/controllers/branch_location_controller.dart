import 'dart:async';

import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/services/locations_services.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/orders/domain/repository/order_repository.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class BranchLocationController extends GetxController {
  final _orderRepo = Get.find<OrderRepository>();
  late GoogleMapController mapController;
  late String name;
  late LatLng branchLocation;

  final StreamController<LatLng> _locationController =
      StreamController<LatLng>.broadcast();
  StreamSubscription? _gpsSubscription;
  StreamSubscription<LatLng>? _locationSubscription;
  Timer? _debounce;

  final Rxn<ApiError> _errorLocationPermission = Rxn<ApiError>();
  final RxBool _loadingPermission = false.obs;
  final Rx<LatLng> _selectedLatLng = const LatLng(33.5138, 36.2765).obs;
  final RxSet<Marker> _markers = <Marker>{}.obs;
  final RxSet<Polyline> _polylines = <Polyline>{}.obs;

  ApiError? get errorLocationPermission => _errorLocationPermission.value;

  bool get loadingPermission => _loadingPermission.value;

  LatLng get selectedLatLng => _selectedLatLng.value;

  Set<Marker> get markers => _markers;

  Set<Polyline> get polylines => _polylines;

  set errorLocationPermission(ApiError? value) =>
      _errorLocationPermission.value = value;

  set loadingPermission(bool value) => _loadingPermission.value = value;

  set selectedLatLng(LatLng value) => _selectedLatLng.value = value;

  set markers(Set<Marker> value) => _markers(value);

  set polylines(Set<Polyline> value) => _polylines(value);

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
        await drawRoute();
        _initPositionStream();
      }
    } on ApiError catch (e) {
      errorLocationPermission = e;
    } finally {
      loadingPermission = false;
    }
  }

  void setBranchMarker() {
    final branchMarker = Marker(
      markerId: const MarkerId('branch'),
      position: branchLocation,
    );
    markers.add(branchMarker);
  }

  Future<void> drawRoute() async {
    final points = await _orderRepo.getRoutePoints(
      origin: selectedLatLng,
      destination: branchLocation,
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

  // ================== Stream Handling ==================

  void _initPositionStream() {
    _gpsSubscription?.cancel();
    _gpsSubscription = LocationService.getPositionStream().listen((event) {
      final newLocation = LatLng(event.latitude, event.longitude);
      _locationController.add(newLocation); // ندفعه للـ controller
    });

    _locationSubscription ??= _locationController.stream.listen(
      _onLocationChanged,
    );
  }

  void _onLocationChanged(LatLng position) {
    selectedLatLng = position;
    _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 1), () async {
      mapController.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: selectedLatLng,
            zoom: 15, // closer like navigation
          ),
        ),
      );
      // await drawRoute();
    });
  }

  @override
  void onInit() {
    name = Get.arguments?['name'] ?? '';
    branchLocation = LatLng(Get.arguments['lat'], Get.arguments['lng']);
    getMyLocation();
    setBranchMarker();
    super.onInit();
  }

  @override
  void onClose() {
    _debounce?.cancel();
    _gpsSubscription?.cancel();
    _locationSubscription?.cancel();
    _locationController.close();
    super.onClose();
  }
}
