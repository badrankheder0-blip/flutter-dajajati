import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum OfferType {
  @JsonValue('BUY_X_GET_Y')
  buyXGetY,
  @JsonValue('BUNDLE')
  bundle,
  @JsonValue('ORDER_DISCOUNT')
  orderDiscount,
  @JsonValue('FREE_DELIVERY')
  freeDelivery,
  @JsonValue('FIRST_ORDER')
  firstOrder,
  @JsonValue('USER_BIRTHDAY')
  userBirthday,
  @JsonValue('DAJAJTI_BIRTHDAY')
  dajajtiBirthday,
  @JsonValue('HAPPY_HOUR')
  happyHour,
  @JsonValue('REFERRAL_REWARD')
  referralReward,
  @JsonValue('CUSTOMER_VIP')
  vipCustomer,
}

extension OfferTypeMessage on OfferType {
  String get cartMessage {
    switch (this) {
      case OfferType.buyXGetY:
        return AppStrings.buyXGetYOfferApplied;

      case OfferType.bundle:
        return AppStrings.bundleDiscountApplied;

      case OfferType.orderDiscount:
        return AppStrings.orderDiscountApplied;

      case OfferType.freeDelivery:
        return AppStrings.freeDeliveryApplied;

      case OfferType.firstOrder:
        return AppStrings.firstOrderDiscount;

      case OfferType.userBirthday:
        return AppStrings.birthdayOfferApplied;

      case OfferType.dajajtiBirthday:
        return AppStrings.dajajatiBirthdayOfferApplied;

      case OfferType.happyHour:
        return AppStrings.happyHourDiscount;

      case OfferType.referralReward:
        return AppStrings.referralRewardApplied;
      case OfferType.vipCustomer:
        return AppStrings.vipDiscountApplied;
    }
  }
}
