import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/address/controllers/my_address_controller.dart';
import 'package:dajajati/features/address/ui/widgets/my_addresses_widgets/address_item.dart';
import 'package:dajajati/features/address/ui/widgets/my_addresses_widgets/empty_addresses_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyAddressPage extends GetView<MyAddressController> {
  const MyAddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: GeneralAppBar(title: AppStrings.myAddress.tr),
        body: RefreshIndicator(
          onRefresh: controller.getMyAddresses,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              if (controller.loadingGetAddresses)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: LoopingVideo(path: UiAssets.loading)),
                )
              else if (controller.myAddresses.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyAddressesWidget(),
                )
              else ...[
                SliverPadding(
                  padding: const .symmetric(horizontal: 24),
                  sliver: SliverList.builder(
                    itemBuilder: (context, index) {
                      final item = controller.myAddresses[index];
                      return AddressItem(
                        item: item,
                        onTapDelete: () => controller.deleteAddress(item.id),
                      );
                    },
                    itemCount: controller.myAddresses.length,
                  ),
                ),
                10.verticalSpace.toSliver,
                SliverPadding(
                  padding: const .symmetric(horizontal: 24),
                  sliver: ElevatedButton(
                    onPressed: () => Get.toNamed(AppRoutes.addAddressRoute),
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Get.theme.colorScheme.primary.withAlpha(50),
                      ),
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(borderRadius: .circular(12)),
                      ),
                      textStyle: WidgetStatePropertyAll(
                        Get.textTheme.labelSmall?.copyWith(
                          fontSize: FontSize.s14,
                          fontWeight: .w700,
                        ),
                      ),
                    ),
                    child: Row(
                      spacing: 16,
                      children: [
                        const Icon(Icons.add, size: 24),
                        Text(AppStrings.addNewAddress.tr),
                      ],
                    ),
                  ).toSliver,
                ),
              ],
            ],
          ),
        ),
        bottomNavigationBar: controller.loadingGetAddresses
            ? null
            : SafeArea(
              child: Padding(
                  padding: const EdgeInsets.only(bottom: 10,right: 24, left: 24),
                  child: ElevatedButton(
                    onPressed: () => Get.toNamed(AppRoutes.addAddressRoute),
                    child: Text(AppStrings.addNewAddress.tr),
                  ),
                ),
            ),
      ),
    );
  }
}
