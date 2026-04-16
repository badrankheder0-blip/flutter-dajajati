import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/orders/controllers/branch_location_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class ShowBranchLocationPage extends GetView<BranchLocationController> {
  const ShowBranchLocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: GeneralAppBar(title: controller.name),
        body: controller.loadingPermission
            ? const Center(child: LoopingVideo(path: UiAssets.loading))
            : controller.errorLocationPermission != null
            ? Center(
                child: Column(
                  mainAxisAlignment: .center,
                  spacing: 20,
                  children: [
                    Image.asset(UiAssets.unknownError, width: 220),
                    Text(
                      controller.errorLocationPermission?.message?.tr ?? '',
                      style: Get.textTheme.titleSmall?.copyWith(
                        fontSize: FontSize.s14,
                        fontWeight: .w500,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: controller.getMyLocation,
                      child: Text(AppStrings.generalRetry.tr),
                    ),
                  ],
                ),
              )
            : GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: controller.selectedLatLng,
                  zoom: 15,
                ),
                markers: controller.markers,
                polylines: controller.polylines,
                onMapCreated: (c) => controller.mapController = c,
                myLocationEnabled: true,
                myLocationButtonEnabled: true,
                webCameraControlEnabled: false,
                padding: const .symmetric(horizontal: 20, vertical: 50),
                compassEnabled: false,
                mapToolbarEnabled: false,
                buildingsEnabled: false,
              ),
      ),
    );
  }
}
