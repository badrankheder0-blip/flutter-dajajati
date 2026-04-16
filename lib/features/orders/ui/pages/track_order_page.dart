import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/date_time_extension.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/orders/controllers/track_order_controller.dart';
import 'package:dajajati/features/orders/data/enum/delivery_status.dart';
import 'package:dajajati/features/orders/data/enum/order_status.dart';
import 'package:dajajati/features/orders/ui/widgets/track_order_widgets/driver_card_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/tracking/tracking_row.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TrackOrderPage extends GetView<TrackOrderController> {
  const TrackOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: GeneralAppBar(title: AppStrings.trackOrder.tr),
        body: controller.loadingOrder
            ? const Center(child: LoopingVideo(path: UiAssets.loading))
            : controller.orderError != null
            ? ApiErrorWidget(type: controller.orderError!)
            : Stack(
                children: [
                  Positioned.fill(
                    child: Obx(
                      () => controller.loadingPermission
                          ? const Center(
                              child: LoopingVideo(path: UiAssets.loading),
                            )
                          : controller.errorLocationPermission != null
                          ? Center(
                              child: Column(
                                mainAxisAlignment: .center,
                                spacing: 20,
                                children: [
                                  Image.asset(
                                    UiAssets.unknownError,
                                    width: 220,
                                  ),
                                  Text(
                                    controller
                                            .errorLocationPermission
                                            ?.message
                                            ?.tr ??
                                        '',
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
                              myLocationEnabled: false,
                              myLocationButtonEnabled: true,
                              webCameraControlEnabled: false,
                              padding: const .symmetric(
                                horizontal: 20,
                                vertical: 50,
                              ),
                              compassEnabled: false,
                              mapToolbarEnabled: false,
                              buildingsEnabled: false,
                            ),
                    ),
                  ),
                  DraggableScrollableSheet(
                    initialChildSize: 0.25,
                    minChildSize: 0.25,
                    maxChildSize: 0.46,
                    snap: true,
                    snapSizes: const [0.25, 0.46],
                    builder: (context, scrollController) {
                      return Container(
                        decoration: BoxDecoration(
                          color: Get.theme.cardColor,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                        ),
                        constraints: const BoxConstraints(
                          maxWidth: 500,
                          minWidth: 500,
                        ),
                        child: ListView(
                          controller: scrollController,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                          ).add(const .only(top: 10, bottom: 24)),
                          children: [
                            Center(
                              child: Container(
                                width: 62,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: Get.theme.colorScheme.secondary
                                      .withAlpha(50),
                                  borderRadius: .circular(11),
                                ),
                              ),
                            ),
                            18.verticalSpace,
                            if (controller.order.delivery.status ==
                                DeliveryStatus.accepted) ...[
                              const DriverCardWidget(),
                              24.verticalSpace,
                            ],
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                              ),
                              child: TrackingRow(
                                status: controller.order.status,
                                isPickup: controller.order.isPickup,
                              ),
                            ),
                            24.verticalSpace,
                            Row(
                              mainAxisAlignment: .spaceBetween,
                              children: [
                                Text(
                                  '${AppStrings.expectedDeliveryTime.tr} :',
                                  style: Get.textTheme.labelSmall?.copyWith(
                                    fontWeight: .w700,
                                    fontSize: FontSize.s16,
                                  ),
                                ),
                                Text(
                                  DateTime.parse(controller.order.createdAt)
                                      .toLocal()
                                      .add(
                                        controller.order.estimatedDeliveryTime
                                            .toInt()
                                            .minutes,
                                      )
                                      .getTime,
                                  style: Get.textTheme.labelSmall?.copyWith(
                                    fontWeight: .w400,
                                    fontSize: FontSize.s16,
                                    color: Get.theme.colorScheme.scrim,
                                  ),
                                ),
                              ],
                            ),
                            24.verticalSpace,
                            Row(
                              mainAxisAlignment: .spaceBetween,
                              children: [
                                Text(
                                  AppStrings.orderDetails.tr,
                                  style: Get.textTheme.labelSmall?.copyWith(
                                    fontWeight: .w700,
                                    fontSize: FontSize.s16,
                                  ),
                                ),
                                InkWell(
                                  onTap: () => Get.toNamed(
                                    AppRoutes.orderDetailsRoute,
                                    arguments: controller.order.id,
                                  ),
                                  child: Container(
                                    padding: const .symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      border: .all(
                                        color: Get
                                            .theme
                                            .colorScheme
                                            .primaryContainer,
                                      ),
                                      borderRadius: .circular(20),
                                    ),
                                    child: Text(
                                      AppStrings.details.tr,
                                      style: Get.textTheme.labelSmall
                                          ?.copyWith(
                                            fontSize: FontSize.s12,
                                            fontWeight: .w500,
                                            color: Get
                                                .theme
                                                .colorScheme
                                                .primaryContainer,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (controller.order.status ==
                                    OrderStatus.pendingFromCustomerCare ||
                                controller.order.status ==
                                    OrderStatus.pendingFromCashier) ...[
                              16.verticalSpace,
                              ElevatedButton(
                                onPressed: () => Get.toNamed(
                                  AppRoutes.cancelOrderRoute,
                                  arguments: controller.order.id,
                                ),
                                style: ButtonStyle(
                                  backgroundColor: WidgetStatePropertyAll(
                                    Get.theme.cardColor,
                                  ),
                                  elevation: const WidgetStatePropertyAll(2),
                                  shadowColor: WidgetStatePropertyAll(
                                    Get.theme.shadowColor.withAlpha(25),
                                  ),
                                ),
                                child: Text(AppStrings.cancelOrder.tr),
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
      ),
    );
  }
}
