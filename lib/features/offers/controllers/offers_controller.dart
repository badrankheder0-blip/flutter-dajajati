import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/offers/data/enum/offer_type.dart';
import 'package:dajajati/features/offers/domain/entities/offer_entity.dart';
import 'package:dajajati/features/offers/domain/repository/offers_repository.dart';
import 'package:get/get.dart';

class OffersController extends GetxController with ApiHelperMixin {
  final _offerRepo = Get.find<OffersRepository>();

  final RxList<OfferEntity> _buyXGetYOffers = <OfferEntity>[].obs;
  final RxList<OfferEntity> _bundleOffer = <OfferEntity>[].obs;
  final RxList<OfferEntity> _happyHourOffers = <OfferEntity>[].obs;
  final RxBool _loadingBuyXGetY = false.obs;
  final RxBool _loadingBundle = false.obs;
  final RxBool _loadingHappyHour = false.obs;
  final RxInt _currentIndex = 0.obs;
  final Rxn<ApiErrorType> _buyXGetYError = Rxn<ApiErrorType>();
  final Rxn<ApiErrorType> _bundleError = Rxn<ApiErrorType>();
  final Rxn<ApiErrorType> _happyHourError = Rxn<ApiErrorType>();

  int get currentIndex => _currentIndex.value;

  List<OfferEntity> get buyXGetYOffers => _buyXGetYOffers;

  List<OfferEntity> get bundleOffer => _bundleOffer;

  List<OfferEntity> get happyHourOffers => _happyHourOffers;

  bool get loadingBuyXGetY => _loadingBuyXGetY.value;

  bool get loadingBundle => _loadingBundle.value;

  bool get loadingHappyHour => _loadingHappyHour.value;

  ApiErrorType? get buyXGetYError => _buyXGetYError.value;

  ApiErrorType? get bundleError => _bundleError.value;

  ApiErrorType? get happyHourError => _happyHourError.value;

  set currentIndex(int value) => _currentIndex.value = value;

  set buyXGetYOffers(List<OfferEntity> value) => _buyXGetYOffers.value = value;

  set bundleOffer(List<OfferEntity> value) => _bundleOffer.value = value;

  set happyHourOffers(List<OfferEntity> value) =>
      _happyHourOffers.value = value;

  set loadingBuyXGetY(bool value) => _loadingBuyXGetY.value = value;

  set loadingBundle(bool value) => _loadingBundle.value = value;

  set loadingHappyHour(bool value) => _loadingHappyHour.value = value;

  set buyXGetYError(ApiErrorType? value) => _buyXGetYError.value = value;

  set bundleError(ApiErrorType? value) => _bundleError.value = value;

  set happyHourError(ApiErrorType? value) => _happyHourError.value = value;

  void onSliderChanged(int value) {
    currentIndex = value;
  }

  Future<void> getOfferByType(OfferType type) async {
    await executeApi(
      action: () async {
        if (type == OfferType.buyXGetY) {
          buyXGetYError = null;
        } else if (type == OfferType.bundle) {
          bundleError = null;
        } else if (type == OfferType.happyHour) {
          happyHourError = null;
        }
        if (type == OfferType.buyXGetY) {
          loadingBuyXGetY = true;
        } else if (type == OfferType.bundle) {
          loadingBundle = true;
        } else if (type == OfferType.happyHour) {
          loadingHappyHour = true;
        }
        final data = await _offerRepo.getOfferByType(type);
        if (type == OfferType.buyXGetY) {
          buyXGetYOffers = data;
        } else if (type == OfferType.bundle) {
          bundleOffer = data;
        } else if (type == OfferType.happyHour) {
          happyHourOffers = data;
        }
      },
      errorHandler: (error) {
        if (type == OfferType.buyXGetY) {
          buyXGetYError = error.type;
        } else if (type == OfferType.bundle) {
          bundleError = error.type;
        } else if (type == OfferType.happyHour) {
          happyHourError = error.type;
        }
      },
      after: () {
        if (type == OfferType.buyXGetY) {
          loadingBuyXGetY = false;
        } else if (type == OfferType.bundle) {
          loadingBundle = false;
        } else if (type == OfferType.happyHour) {
          loadingHappyHour = false;
        }
      },
    );
  }

  Future<void> refreshController() async {
    loadingHappyHour = true;
    loadingBundle = true;
    loadingBuyXGetY = true;
    await getOfferByType(OfferType.buyXGetY);
    await getOfferByType(OfferType.bundle);
    await getOfferByType(OfferType.happyHour);
  }

  @override
  void onInit() {
    refreshController();
    super.onInit();
  }

  @override
  void onClose() {
    _buyXGetYOffers.close();
    _bundleOffer.close();
    _happyHourOffers.close();
    _loadingBuyXGetY.close();
    _loadingBundle.close();
    _loadingHappyHour.close();
    _currentIndex.close();
    _buyXGetYError.close();
    _bundleError.close();
    _happyHourError.close();
    super.onClose();
  }
}
