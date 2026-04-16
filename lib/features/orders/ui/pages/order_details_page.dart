import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/orders/controllers/order_details_controller.dart';
import 'package:dajajati/features/orders/ui/widgets/order_details_widgets/order_details_address_widget.dart';
import 'package:dajajati/features/orders/ui/widgets/order_details_widgets/order_details_app_bar.dart';
import 'package:dajajati/features/orders/ui/widgets/order_details_widgets/order_details_bill_widget.dart';
import 'package:dajajati/features/orders/ui/widgets/order_details_widgets/order_details_buttons_widget.dart';
import 'package:dajajati/features/orders/ui/widgets/order_details_widgets/order_details_products_list.dart';
import 'package:dajajati/features/orders/ui/widgets/order_details_widgets/order_state_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderDetailsPage extends GetView<OrderDetailsController> {
  const OrderDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const OrderDetailsAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: RefreshIndicator(
          onRefresh: controller.getOrder,
          child: Obx(
            () => CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                if (controller.loadingOrder)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(child: LoopingVideo(path: UiAssets.loading)),
                  )
                else if (controller.orderError != null)
                  SliverPadding(
                    padding: const .symmetric(horizontal: 24),
                    sliver: SliverFillRemaining(
                      child: ApiErrorWidget(type: controller.orderError!),
                    ),
                  )
                else ...[
                  const SliverPadding(
                    padding: .symmetric(horizontal: 24),
                    sliver: OrderStateWidget(),
                  ),
                  const SliverPadding(
                    padding: .symmetric(horizontal: 24),
                    sliver: OrderDetailsProductsList(),
                  ),
                  24.verticalSpace.toSliver,
                  const SliverPadding(
                    padding: .symmetric(horizontal: 24),
                    sliver: OrderDetailsAddressWidget(),
                  ),
                  24.verticalSpace.toSliver,
                  SliverPadding(
                    padding: const .symmetric(horizontal: 24),
                    sliver: OrderDetailsBillWidget(
                      deliveryCost: controller.order.deliveryFee,
                      discount: controller.order.discount,
                      finalTotal: controller.order.totalAmountWithDeliveryFee,
                      total: controller.getTotal(),
                    ).toSliver,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const OrderDetailsButtonsWidget(),
    );
  }
}
