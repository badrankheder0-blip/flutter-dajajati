import 'package:dajajati/features/home/data/enum/ai_role.dart';
import 'package:dajajati/features/home/data/enum/branch_status.dart';
import 'package:dajajati/features/home/data/enum/coupon_status.dart';
import 'package:dajajati/features/home/data/enum/coupon_type.dart';
import 'package:dajajati/features/home/data/enum/discount_type.dart';
import 'package:dajajati/features/home/data/enum/product_availability.dart';
import 'package:dajajati/features/home/data/enum/product_status.dart';
import 'package:dajajati/features/home/data/models/ai_conversation_model.dart';
import 'package:dajajati/features/home/data/models/ai_message_model.dart';
import 'package:dajajati/features/home/data/models/ai_response_model.dart';
import 'package:dajajati/features/home/data/models/branch_details_model.dart';
import 'package:dajajati/features/home/data/models/branch_model.dart';
import 'package:dajajati/features/home/data/models/category_model.dart';
import 'package:dajajati/features/home/data/models/category_slider_model.dart';
import 'package:dajajati/features/home/data/models/point_progress_model.dart';
import 'package:dajajati/features/home/data/models/point_store_model.dart';
import 'package:dajajati/features/home/data/models/product_model.dart';
import 'package:dajajati/features/home/data/models/redeem_code_model.dart';
import 'package:dajajati/features/home/data/models/slider_model.dart';
import 'package:dajajati/features/home/domain/entities/ai_conversation_entity.dart';
import 'package:dajajati/features/home/domain/entities/ai_message_entity.dart';
import 'package:dajajati/features/home/domain/entities/ai_response_entity.dart';
import 'package:dajajati/features/home/domain/entities/branch_details_entity.dart';
import 'package:dajajati/features/home/domain/entities/branch_entity.dart';
import 'package:dajajati/features/home/domain/entities/category_entity.dart';
import 'package:dajajati/features/home/domain/entities/category_slider_entity.dart';
import 'package:dajajati/features/home/domain/entities/point_progress_entity.dart';
import 'package:dajajati/features/home/domain/entities/point_store_entity.dart';
import 'package:dajajati/features/home/domain/entities/product_entity.dart';
import 'package:dajajati/features/home/domain/entities/redeem_code_entity.dart';
import 'package:dajajati/features/home/domain/entities/slider_entity.dart';
import 'package:dajajati/features/notifications/data/enum/notification_type.dart';
import 'package:dajajati/features/notifications/data/mapper/notification_mapper.dart';
import 'package:dajajati/features/notifications/data/models/notification_model.dart';

extension CategoryMapper on CategoryModel? {
  CategoryEntity toDomain() {
    return CategoryEntity(
      id: this?.id ?? 0,
      name: this?.name ?? '',
      description: this?.description ?? '',
      icon: this?.icon ?? '',
      iconUrl: this?.iconUrl ?? '',
      products: this?.products?.map((e) => e.toDomain()).toList() ?? [],
    );
  }
}

extension ChoicesMapper on ChoicesModel? {
  ChoicesEntity toDomain() {
    return ChoicesEntity(
      id: this?.id ?? 0,
      optionId: this?.optionId ?? 0,
      name: this?.name ?? '',
      priceModifier: this?.priceModifier ?? '',
    );
  }
}

extension ProductOptionMapper on ProductOptionModel? {
  ProductOptionEntity toDomain() {
    return ProductOptionEntity(
      id: this?.id ?? 0,
      productId: this?.productId ?? 0,
      name: this?.name ?? '',
      required: this?.required ?? false,
      multiple: this?.multiple ?? false,
      choices: this?.choices?.map((e) => e.toDomain()).toList() ?? [],
    );
  }
}

extension ProductMapper on ProductModel? {
  ProductEntity toDomain() {
    return ProductEntity(
      id: this?.id ?? 0,
      name: this?.name ?? '',
      description: this?.description ?? '',
      price: this?.price ?? 0,
      discount: this?.discount ?? '',
      couponCode: this?.couponCode ?? '',
      points: this?.points ?? 0,
      categoryId: this?.categoryId ?? 0,
      inStock: this?.inStock ?? false,
      searchCount: this?.searchCount ?? 0,
      category: this?.category?.toDomain() ?? CategoryModel().toDomain(),
      productOptions:
          this?.productOptions?.map((e) => e.toDomain()).toList() ?? [],
      oldPrice: this?.oldPrice ?? 0,
      inWishlist: this?.inWishlist ?? false,
      availabilityType:
          this?.availabilityType ?? ProductAvailability.allBranches,
      availableBranchIds: this?.availableBranchIds ?? [],
      imageUrl: this?.imageUrl ?? '',
      isOffer: this?.isOffer ?? false,
      productId: this?.productId ?? [],
      status: this?.status ?? ProductStatus.inActive,
      budgetBranches:
          this?.budgetBranches?.map((e) => e.toDomain()).toList() ?? [],
    );
  }
}

extension BudgetBranchesMapper on BudgetBranchesModel? {
  BudgetBranchesEntity toDomain() {
    return BudgetBranchesEntity(id: this?.id ?? 0, name: this?.name ?? '');
  }
}

extension BranchMapper on BranchModel? {
  BranchEntity toDomain() {
    return BranchEntity(
      id: this?.id ?? 0,
      name: this?.name ?? '',
      address: this?.address ?? '',
      location: this?.location ?? '',
      image: this?.image ?? '',
      latitude: this?.latitude ?? '',
      longitude: this?.longitude ?? '',
      phone: this?.phone ?? '',
      isCongested: this?.isCongested ?? false,
      congestionExtraMinutes: this?.congestionExtraMinutes ?? 0,
      imageUrl: this?.imageUrl ?? '',
      isOpen: this?.isOpen ?? false,
      status: this?.status ?? BranchStatus.closed,
    );
  }
}

extension CategorySliderMapper on CategorySliderModel? {
  CategorySliderEntity toDomain() {
    return CategorySliderEntity(
      id: this?.id ?? 0,
      order: this?.order ?? 0,
      media: this?.media?.toDomain() ?? MediaModel().toDomain(),
    );
  }
}

extension MediaMapper on MediaModel? {
  MediaEntity toDomain() {
    return MediaEntity(
      url: this?.url ?? '',
      usage: this?.usage ?? '',
      key: this?.key ?? '',
    );
  }
}

extension SliderMapper on SliderModel? {
  SliderEntity toDomain() {
    return SliderEntity(
      id: this?.id ?? 0,
      title: this?.title ?? '',
      subtitle: this?.subtitle ?? '',
      mediaUrl: this?.mediaUrl ?? '',
      link: this?.link ?? '',
      order: this?.order ?? 0,
      type: this?.type ?? NotificationType.other,
      data: this?.data?.toDomain() ?? NotificationPaylodModel().toDomain(),
    );
  }
}

extension BranchDetailsMapper on BranchDetailsModel? {
  BranchDetailsEntity toDomain() {
    return BranchDetailsEntity(
      branch: this?.branch?.toDomain() ?? BranchModel().toDomain(),
      categories: this?.categories?.map((e) => e.toDomain()).toList() ?? [],
    );
  }
}

extension AiConversationMapper on AiConversationModel? {
  AiConversationEntity toDomain() {
    return AiConversationEntity(
      id: this?.id ?? '',
      title: this?.title ?? '',
      openaiConversationId: this?.openaiConversationId ?? '',
      createdAt: this?.createdAt ?? '',
      updatedAt: this?.updatedAt ?? '',
    );
  }
}

extension AiMessageMapper on AiMessageModel? {
  AiMessageEntity toDomain() {
    return AiMessageEntity(
      id: this?.id ?? '',
      role: this?.role ?? AiRole.user,
      text: this?.text ?? '',
      createdAt: this?.createdAt ?? '',
    );
  }
}

extension AiResponseMapper on AiResponseModel? {
  AiResponseEntity toDomain() {
    return AiResponseEntity(
      conversationId: this?.conversationId ?? '',
      userMessage: this?.userMessage ?? '',
      botMessage: this?.botMessage ?? '',
    );
  }
}

extension ProgressRewardMapper on ProgressRewardModel? {
  ProgressRewardEntity toDomain() {
    return ProgressRewardEntity(
      id: this?.id ?? 0,
      rewardName: this?.rewardName ?? '',
      requiredPoints: this?.requiredPoints ?? 0,
      progressPercent: this?.progressPercent ?? 0,
      status: this?.status ?? CouponStatus.notEligible,
    );
  }
}

extension PointProgressMapper on PointProgressModel? {
  PointProgressEntity toDomain() {
    return PointProgressEntity(
      userPoints: this?.userPoints ?? 0,
      nextReward:
          this?.nextReward?.toDomain() ?? ProgressRewardModel().toDomain(),
      progressPercent: this?.progressPercent ?? 0,
      rewards: this?.rewards?.map((e) => e.toDomain()).toList() ?? [],
    );
  }
}

extension PointStoreMapper on PointStoreModel? {
  PointStoreEntity toDomain() {
    return PointStoreEntity(
      id: this?.id ?? 0,
      rewardName: this?.rewardName ?? '',
      title: this?.title ?? '',
      description: this?.description ?? '',
      requiredPoints: this?.requiredPoints ?? 0,
      discountType: this?.discountType?.toDomain() ?? DiscountType.amount,
      discountValue: this?.discountValue ?? 0,
      appliesto: this?.appliesto ?? CouponType.orderSubtotal,
      status: this?.status ?? CouponStatus.notEligible,
      userPoints: this?.userPoints ?? 0,
    );
  }
}

extension RedeemCodeMapper on RedeemCodeModel? {
  RedeemCodeEntity toDomain() {
    return RedeemCodeEntity(
      code: this?.code ?? '',
      remainingUses: this?.remainingUses ?? 0,
      status: this?.status ?? CouponStatus.notActive,
      rewardId: this?.rewardId ?? 0,
      rewardName: this?.rewardName ?? '',
    );
  }
}
