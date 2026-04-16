import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/home/domain/entities/product_entity.dart';
import 'package:dajajati/features/home/domain/repository/home_repository.dart';
import 'package:get/get.dart';

class FavoriteController extends GetxController with ApiHelperMixin {
  final _homeRepo = Get.find<HomeRepository>();

  final RxBool _loadingFavorite = false.obs;
  final RxList<ProductEntity> _products = <ProductEntity>[].obs;
  final Rxn<ApiErrorType> _errorType = Rxn<ApiErrorType>();

  bool get loadingFavorite => _loadingFavorite.value;

  List<ProductEntity> get products => _products;

  ApiErrorType? get errorType => _errorType.value;

  set loadingFavorite(bool value) => _loadingFavorite.value = value;

  set products(List<ProductEntity> value) => _products.value = value;

  set errorType(ApiErrorType? value) => _errorType.value = value;

  Future<void> getFavoriteProducts() async {
    await executeApi(
      action: () async {
        loadingFavorite = true;
        errorType = null;
        products = await _homeRepo.getFavoriteProducts();
      },
      errorHandler: (error) => errorType = error.type,
      after: () => loadingFavorite = false,
    );
  }

  @override
  void onInit() {
    getFavoriteProducts();
    super.onInit();
  }
}
