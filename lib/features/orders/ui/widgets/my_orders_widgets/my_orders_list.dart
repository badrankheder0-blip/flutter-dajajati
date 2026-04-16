import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/orders/controllers/my_orders_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'empty_orders_widget.dart';
import 'order_item.dart';

class MyOrdersList extends GetView<MyOrdersController> {
  const MyOrdersList({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: RefreshIndicator(
        onRefresh: controller.getOrders,
        child: Obx(
          () => CustomScrollView(
            controller: controller.scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              if (controller.loadingOrders)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: LoopingVideo(path: UiAssets.loading)),
                )
              else if (controller.errorOrders != null)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: ApiErrorWidget(type: controller.errorOrders!),
                  ),
                )
              else if (controller.orders.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyOrdersWidget(),
                )
              else
                SliverPadding(
                  padding: const .symmetric(horizontal: 24, vertical: 20),
                  sliver: SliverList.separated(
                    itemBuilder: (context, index) {
                      if (index == controller.orders.length) {
                        return const Center(
                          child: CupertinoActivityIndicator(),
                        );
                      }
                      return OrderItem(item: controller.orders[index]);
                    },
                    separatorBuilder: (context, index) => 12.verticalSpace,
                    itemCount: controller.loadingOrdersPagination
                        ? controller.orders.length + 1
                        : controller.orders.length,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
