import 'package:get/get.dart';
import '../../../../app/core/function/function.dart';
import '../../data/apis/offers_apis.dart';
import '../../data/mapper/offers_mapper.dart';
import '../entities/offer_entity.dart';
import '../../data/enum/offer_type.dart';

abstract class OffersRepository {
  Future<List<OfferEntity>> getOfferByType(OfferType type);
  Future<OfferEntity> getOfferByID(int id);
}

class OffersRepositoryImpl extends OffersRepository {
  final _offersApis = Get.find<OffersApis>();

  @override
  Future<List<OfferEntity>> getOfferByType(OfferType type) async {
    return await handleRepoData(() async {
      const $OfferTypeEnumMap = {
        OfferType.buyXGetY: 'BUY_X_GET_Y',
        OfferType.bundle: 'BUNDLE',
        OfferType.orderDiscount: 'ORDER_DISCOUNT',
        OfferType.freeDelivery: 'FREE_DELIVERY',
        OfferType.firstOrder: 'FIRST_ORDER',
        OfferType.userBirthday: 'USER_BIRTHDAY',
        OfferType.dajajtiBirthday: 'DAJAJTI_BIRTHDAY',
        OfferType.happyHour: 'HAPPY_HOUR',
        OfferType.referralReward: 'REFERRAL_REWARD',
      };
      final response = await _offersApis.getOfferByType(
        $OfferTypeEnumMap[type]!,
      );
      return response?.map((e) => e.toDomain()).toList() ?? [];
    });
  }

  @override
  Future<OfferEntity> getOfferByID(int id) async {
    return await handleRepoData(() async {
      final response = await _offersApis.getOfferByID(id);
      return response.toDomain();
    });
  }
}
