import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/address/controllers/add_address_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/general_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddAddressPage extends GetView<AddAddressController> {
  const AddAddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isKeyboardOpen = MediaQuery.viewInsetsOf(context).bottom != 0;

    if (isKeyboardOpen) {
      controller.draggableScrollableController.animateTo(
        0.68,
        duration: const Duration(milliseconds: 200),
        curve: Curves.linear,
      );
    }

    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.addNewAddress.tr),
      body: Obx(
        () => controller.loadingPermission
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
            : Stack(
                children: [
                  GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: controller.selectedLatLng,
                      zoom: 15,
                    ),
                    onMapCreated: (c) => controller.mapController = c,
                    onCameraMove: controller.onCameraMove,
                    onCameraIdle: controller.onCameraIdle,
                    myLocationEnabled: false,
                    myLocationButtonEnabled: false,
                    webCameraControlEnabled: false,
                    compassEnabled: false,
                    mapToolbarEnabled: false,
                    buildingsEnabled: false,
                  ),
                  Align(
                    alignment: .center,
                    child: IgnorePointer(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        transform: Matrix4.translationValues(
                          0,
                          controller.isMoving ? -10 : 0,
                          0,
                        ),
                        child: const Icon(
                          Icons.location_pin,
                          size: 50,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ),
                  DraggableScrollableSheet(
                    initialChildSize: 0.4,
                    minChildSize: 0.4,
                    maxChildSize: 0.68,
                    controller: controller.draggableScrollableController,
                    snap: true,
                    snapSizes: const [0.4, 0.68],
                    builder: (context, scrollController) {
                      final bootom = MediaQuery.viewInsetsOf(context).bottom;
                      return Container(
                        padding: .only(bottom: bootom + 20),
                        decoration: BoxDecoration(
                          color: Get.theme.cardColor,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                        ),
                        constraints: const BoxConstraints(maxWidth: 500),
                        child: Form(
                          key: controller.formKey,
                          child: Obx(
                            () => ListView(
                              controller: scrollController,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                              ),
                              children: [
                                10.verticalSpace,
                                Center(
                                  child: Container(
                                    width: 60,
                                    height: 4,
                                    decoration: BoxDecoration(
                                      color: Get.theme.colorScheme.secondary
                                          .withAlpha(50),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                                18.verticalSpace,
                                Center(
                                  child: Text(
                                    AppStrings.location.tr,
                                    style: Get.textTheme.labelSmall?.copyWith(
                                      fontSize: FontSize.s18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                24.verticalSpace,
                                // Name
                                TextFormField(
                                  controller: controller.areaController,
                                  textInputAction: TextInputAction.next,
                                  readOnly: true,
                                  onTapOutside: (event) =>
                                      FocusScope.of(context).unfocus(),
                                  decoration: InputDecoration(
                                    hintText: AppStrings.area.tr,
                                    suffixIcon: const Padding(
                                      padding: EdgeInsets.all(12),
                                      child: AppIcon(icon: UiAssets.point),
                                    ),
                                    error: controller.errorArea.isNotEmpty
                                        ? GeneralErrorWidget(
                                            error: controller.errorArea,
                                          )
                                        : null,
                                  ),
                                  validator: (value) {
                                    final validator =
                                        FormBuilderValidators.required(
                                          errorText: AppStrings.vRequired.tr,
                                        );
                                    controller.errorArea =
                                        validator(value) ?? '';
                                    return null;
                                  },
                                ),
                                16.verticalSpace,
                                // Area
                                TextFormField(
                                  controller: controller.nameController,
                                  textInputAction: TextInputAction.next,
                                  onTapOutside: (event) =>
                                      FocusScope.of(context).unfocus(),
                                  decoration: InputDecoration(
                                    hintText: AppStrings.addressName.tr,
                                    error: controller.errorName.isNotEmpty
                                        ? GeneralErrorWidget(
                                            error: controller.errorName,
                                          )
                                        : null,
                                  ),
                                  validator: (value) {
                                    final validator =
                                        FormBuilderValidators.required(
                                          errorText: AppStrings.vRequired.tr,
                                        );
                                    controller.errorName =
                                        validator(value) ?? '';
                                    return null;
                                  },
                                ),
                                16.verticalSpace,
                                // Street
                                TextFormField(
                                  controller: controller.streetController,
                                  textInputAction: TextInputAction.next,
                                  onTapOutside: (event) =>
                                      FocusScope.of(context).unfocus(),
                                  decoration: InputDecoration(
                                    hintText: AppStrings.streetName.tr,
                                    error: controller.errorStreet.isNotEmpty
                                        ? GeneralErrorWidget(
                                            error: controller.errorStreet,
                                          )
                                        : null,
                                  ),
                                  validator: (value) {
                                    final validator =
                                        FormBuilderValidators.required(
                                          errorText: AppStrings.vRequired.tr,
                                        );
                                    controller.errorStreet =
                                        validator(value) ?? '';
                                    return null;
                                  },
                                ),
                                16.verticalSpace,
                                // Building
                                TextFormField(
                                  controller:
                                      controller.buildingNumberController,
                                  textInputAction: TextInputAction.next,
                                  onTapOutside: (event) =>
                                      FocusScope.of(context).unfocus(),
                                  decoration: InputDecoration(
                                    hintText: AppStrings.buildingNumber.tr,
                                    error:
                                        controller
                                            .errorBuildingNumber
                                            .isNotEmpty
                                        ? GeneralErrorWidget(
                                            error:
                                                controller.errorBuildingNumber,
                                          )
                                        : null,
                                  ),
                                  validator: (value) {
                                    final validator =
                                        FormBuilderValidators.required(
                                          errorText: AppStrings.vRequired.tr,
                                        );
                                    controller.errorBuildingNumber =
                                        validator(value) ?? '';
                                    return null;
                                  },
                                ),
                                16.verticalSpace,
                                // Details (Optional)
                                TextFormField(
                                  controller: controller.detailsController,
                                  textInputAction: TextInputAction.next,
                                  onTapOutside: (event) =>
                                      FocusScope.of(context).unfocus(),
                                  validator: (value) {
                                    final validator =
                                        FormBuilderValidators.required(
                                          errorText: AppStrings.vRequired.tr,
                                        );
                                    controller.errorDetails =
                                        validator(value) ?? '';
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    hintText: AppStrings.detailedAddress.tr,
                                    error: controller.errorDetails.isNotEmpty
                                        ? GeneralErrorWidget(
                                            error: controller.errorDetails,
                                          )
                                        : null,
                                  ),
                                ),
                                30.verticalSpace,
                                ElevatedButton(
                                  onPressed: controller.onSubmit,
                                  child: controller.loadingAddApi
                                      ? const CupertinoActivityIndicator()
                                      : Text(AppStrings.generalSave.tr),
                                ),
                                30.verticalSpace,
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
      ),
      resizeToAvoidBottomInset: false,
    );
  }
}
