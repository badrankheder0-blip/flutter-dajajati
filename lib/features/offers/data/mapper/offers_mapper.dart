import '../../domain/entities/offer_entity.dart';
import '../models/offer_model.dart';
import '../enum/offer_type.dart';

extension OfferMapper on OfferModel? {
  OfferEntity toDomain() {
    return OfferEntity(
      id: this?.id ?? 0,
      type: this?.type ?? OfferType.buyXGetY,
      name: this?.name ?? '',
      description: this?.description ?? '',
      sliderImage: this?.sliderImage ?? '',
      startDate: this?.startDate ?? '',
      endDate: this?.endDate ?? '',
      notificationText: this?.notificationText ?? '',
      active: this?.active ?? false,
      productIds: this?.productIds ?? [],
      categoryIds: this?.categoryIds ?? [],
      buyQuantity: this?.buyQuantity ?? 0,
      getQuantity: this?.getQuantity ?? 0,
      bundleProducts: this?.bundleProducts ?? [],
      startTime: this?.startTime ?? '',
      endTime: this?.endTime ?? '',
      daysOfWeek: this?.daysOfWeek ?? [],
      createdAt: this?.createdAt ?? '',
      updatedAt: this?.updatedAt ?? '',
      priceAfter: this?.priceAfter ?? 0,
      priceBefore: this?.priceBefore ?? 0,
    );
  }
}
