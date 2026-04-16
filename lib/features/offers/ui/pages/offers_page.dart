import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/main/controllers/main_controller.dart';
import 'package:dajajati/features/offers/controllers/offers_controller.dart';
import 'package:dajajati/features/offers/data/enum/offer_type.dart';
import 'package:dajajati/features/offers/ui/widgets/offers_widgets/offers_list.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OffersPage extends GetView<OffersController> {
  const OffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(
        title: AppStrings.offers.tr,
        onTapBack: () => Get.find<MainController>().setIndex(0),
      ),
      body: Padding(
        padding: const .only(bottom: 10),
        child: Obx(
          () => RefreshIndicator(
            onRefresh: controller.refreshController,
            child: CustomScrollView(
              slivers: [
                20.verticalSpace.toSliver,
                OffersList(
                  type: OfferType.buyXGetY,
                  loading: controller.loadingBuyXGetY,
                  data: controller.buyXGetYOffers,
                  error: controller.buyXGetYError,
                ),
                OffersList(
                  type: OfferType.bundle,
                  loading: controller.loadingBundle,
                  data: controller.bundleOffer,
                  error: controller.bundleError,
                ),
                OffersList(
                  type: OfferType.happyHour,
                  loading: controller.loadingHappyHour,
                  data: controller.happyHourOffers,
                  error: controller.happyHourError,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
