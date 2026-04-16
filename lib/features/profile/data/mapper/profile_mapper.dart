import 'package:dajajati/features/home/data/enum/coupon_status.dart';
import 'package:dajajati/features/home/data/enum/discount_type.dart';
import 'package:dajajati/features/home/data/mapper/home_mapper.dart';
import 'package:dajajati/features/home/data/models/point_store_model.dart';
import 'package:dajajati/features/profile/data/models/balance_model.dart';
import 'package:dajajati/features/profile/data/models/faqs_model.dart';
import 'package:dajajati/features/profile/data/models/my_codes_model.dart';
import 'package:dajajati/features/profile/data/models/referral_model.dart';
import 'package:dajajati/features/profile/data/models/support_model.dart';
import 'package:dajajati/features/profile/data/models/terms_and_condition_model.dart';
import 'package:dajajati/features/profile/data/models/vip_discount_model.dart';
import 'package:dajajati/features/profile/domain/entities/balance_entity.dart';
import 'package:dajajati/features/profile/domain/entities/faqs_entity.dart';
import 'package:dajajati/features/profile/domain/entities/my_codes_entity.dart';
import 'package:dajajati/features/profile/domain/entities/referral_entity.dart';
import 'package:dajajati/features/profile/domain/entities/support_entity.dart';
import 'package:dajajati/features/profile/domain/entities/terms_and_condition_entity.dart';
import 'package:dajajati/features/profile/domain/entities/vip_discount_entity.dart';

extension FaqsMapper on FaqsModel? {
  FaqsEntity toDomain() {
    return FaqsEntity(
      id: this?.id ?? 0,
      question: this?.question ?? '',
      answer: this?.answer ?? '',
      order: this?.order ?? 0,
      active: this?.active ?? false,
    );
  }
}

extension BalanceMapper on BalanceModel? {
  BalanceEntity toDomain() {
    return BalanceEntity(balance: this?.balance ?? 0);
  }
}

extension SupportMapper on SupportModel? {
  SupportEntity toDomain() {
    return SupportEntity(
      id: this?.id ?? 0,
      title: this?.title ?? '',
      icon: this?.icon ?? '',
    );
  }
}

extension TermsAndConditionMapper on TermsAndConditionModel? {
  TermsAndConditionEntity toDomain() {
    return TermsAndConditionEntity(
      id: this?.id ?? 0,
      title: this?.title ?? '',
      content: this?.content ?? '',
      version: this?.version ?? '',
    );
  }
}

extension VipDiscountMapper on VipDiscountModel? {
  VipDiscountEntity toDomain() {
    return VipDiscountEntity(
      id: this?.id ?? 0,
      discountType: this?.discountType?.toDomain() ?? DiscountType.amount,
      discountValue: this?.discountValue ?? 0,
      deliveryDiscount: this?.deliveryDiscount ?? 0,
      notificationText: this?.notificationText ?? '',
      status: this?.status ?? CouponStatus.notActive,
    );
  }
}

extension ReferralMapper on ReferralModel? {
  ReferralEntity toDomain() {
    return ReferralEntity(
      referralCode: this?.referralCode ?? '',
      inviteLink: this?.inviteLink ?? '',
      pointsPerReferral: this?.pointsPerReferral ?? 0,
    );
  }
}

extension MyCodesMapper on MyCodesModel? {
  MyCodesEntity toDomain() {
    return MyCodesEntity(
      id: this?.id ?? 0,
      code: this?.code ?? '',
      status: this?.status ?? CouponStatus.notActive,
      remainingUses: this?.remainingUses ?? 0,
      reward: this?.reward?.toDomain() ?? PointStoreModel().toDomain(),
    );
  }
}
