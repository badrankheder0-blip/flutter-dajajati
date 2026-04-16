import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/home/data/mapper/home_mapper.dart';
import 'package:dajajati/features/home/data/models/product_model.dart';
import 'package:dajajati/features/offers/data/enum/offer_type.dart';
import 'package:dajajati/features/offers/domain/entities/offer_entity.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/product/product_item.dart';
import 'package:dajajati/features/shared/ui/widgets/product/product_loading.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OffersList extends StatelessWidget {
  final OfferType type;
  final bool loading;
  final List<OfferEntity> data;
  final ApiErrorType? error;

  const OffersList({
    super.key,
    required this.type,
    required this.loading,
    required this.data,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        if (loading) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              getListNameByType(),
              style: Get.textTheme.labelSmall?.copyWith(
                fontSize: FontSize.s16,
                fontWeight: .w700,
              ),
            ),
          ),
          26.verticalSpace,
          SizedBox(
            height: 207,
            child: ListView.separated(
              clipBehavior: .none,
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => const ProductLoading(),
              separatorBuilder: (context, index) => 10.horizontalSpace,
              itemCount: 6,
            ),
          ),
          Divider(
            color: Get.theme.colorScheme.primary.withAlpha(100),
            endIndent: 8,
            indent: 8,
            thickness: 3,
            height: 66,
          ),
        ] else if (error != null) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              getListNameByType(),
              style: Get.textTheme.labelSmall?.copyWith(
                fontSize: FontSize.s16,
                fontWeight: .w700,
              ),
            ),
          ),
          26.verticalSpace,
          ApiErrorWidget(type: error!),
        ] else if (data.isEmpty)
          const SizedBox.shrink()
        else ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              getListNameByType(),
              style: Get.textTheme.labelSmall?.copyWith(
                fontSize: FontSize.s16,
                fontWeight: .w700,
              ),
            ),
          ),
          26.verticalSpace,
          SizedBox(
            height: 207,
            child: ListView.separated(
              clipBehavior: .none,
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final item = data[index];
                return ProductItem(
                  cancelFavorite: true,
                  item: ProductModel(
                    id: item.id,
                    name: item.name,
                    description: item.description,
                    imageUrl: item.sliderImage,
                    isOffer: true,
                    productId: item.productIds,
                    oldPrice: item.priceBefore,
                    price: item.priceAfter,
                    status: .active,
                  ).toDomain(),
                );
              },
              separatorBuilder: (context, index) => 10.horizontalSpace,
              itemCount: data.length,
            ),
          ),
          Divider(
            color: Get.theme.colorScheme.primary.withAlpha(100),
            endIndent: 8,
            indent: 8,
            thickness: 3,
            height: 66,
          ),
        ],
      ],
    ).toSliver;
  }

  String getListNameByType() {
    switch (type) {
      case OfferType.buyXGetY:
        return AppStrings.buyXGetY.trParams({'x': 'X', 'y': 'Y'});
      case OfferType.bundle:
        return AppStrings.bundle.tr;
      case OfferType.orderDiscount:
        return AppStrings.orderDiscount.tr;
      case OfferType.freeDelivery:
        return AppStrings.freeDelivery.tr;
      case OfferType.firstOrder:
        return AppStrings.firstOrder.tr;
      case OfferType.userBirthday:
        return AppStrings.userBirthday.tr;
      case OfferType.dajajtiBirthday:
        return AppStrings.dajajtiBirthday.tr;
      case OfferType.happyHour:
        return AppStrings.happyHour.tr;
      case OfferType.referralReward:
        return AppStrings.referralReward.tr;
      case OfferType.vipCustomer:
        return AppStrings.vipCustomer.tr;
    }
  }
}
