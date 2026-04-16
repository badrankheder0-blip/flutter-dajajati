import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/currency_extension.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:dajajati/features/cart/ui/widgets/cart_widgets/cart_products_list.dart';
import 'package:dajajati/features/cart/ui/widgets/cart_widgets/cart_total_and_button.dart';
import 'package:dajajati/features/cart/ui/widgets/cart_widgets/empty_cart_widget.dart';
import 'package:dajajati/features/cart/ui/widgets/cart_widgets/order_summary_widget.dart';
import 'package:dajajati/features/offers/data/enum/offer_type.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final controller = Get.find<CartController>();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      controller.getCart();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: GeneralAppBar(title: AppStrings.yourCart.tr),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: RefreshIndicator(
            onRefresh: controller.getCart,
            child: CustomScrollView(
              slivers: [
                if (controller.loadingCart)
                  const SliverFillRemaining(
                    child: Center(child: LoopingVideo(path: UiAssets.loading)),
                  )
                else if (controller.errorCart != null)
                  SliverFillRemaining(
                    child: ApiErrorWidget(type: controller.errorCart!),
                  )
                else if (controller.products.isEmpty)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyCartWidget(),
                  )
                else ...[
                  if (controller.cart.appliedOffers.isNotEmpty)
                    ...List.generate(controller.cart.appliedOffers.length, (
                      index,
                    ) {
                      final item = controller.cart.appliedOffers[index];
                      return Text(
                        '${item.type.cartMessage.tr}: ${(num.tryParse(item.discountAmount) ?? 0).formatCurrency}',
                        style: Get.textTheme.titleSmall?.copyWith(
                          fontSize: FontSize.s14,
                          fontWeight: .w500,
                        ),
                      ).toSliver;
                    }),
                  20.verticalSpace.toSliver,
                  // const FreeDeliveryWidget(),
                  const OrderSummaryWidget(),
                  const CartProductsList(),
                ],
              ],
            ),
          ),
        ),
        bottomNavigationBar:
            controller.products.isEmpty || controller.loadingCart
            ? null
            : const CartTotalAndButton(),
      ),
    );
  }
}
