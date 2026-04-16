import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:dajajati/features/home/data/mapper/home_mapper.dart';
import 'package:dajajati/features/home/data/models/category_model.dart';
import 'package:dajajati/features/home/domain/entities/category_entity.dart';
import 'package:dajajati/features/home/domain/entities/product_entity.dart';
import 'package:dajajati/features/home/domain/entities/slider_entity.dart';
import 'package:dajajati/features/home/domain/repository/home_repository.dart';
import 'package:dajajati/features/shared/data/mapper/base_pagination_mapper.dart';
import 'package:dajajati/features/shared/data/models/base_pagination_model.dart';
import 'package:dajajati/features/shared/data/params/pagination_params.dart';
import 'package:dajajati/features/shared/domain/entities/base_pagination_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class CategoryDetailsController extends GetxController with ApiHelperMixin {
  final _homeRepo = Get.find<HomeRepository>();
  final cartController = Get.find<CartController>();
  final ScrollController scrollController = ScrollController();
  MetaEntity metaEntity = MetaModel().toDomain();
  int page = 1;

  final RxInt _currentSliderIndex = 0.obs;
  final RxList<CategoryEntity> _categories = <CategoryEntity>[].obs;
  final Rx<CategoryEntity> _selectedCategory = CategoryModel().toDomain().obs;
  final RxBool _loadingProducts = false.obs;
  final RxBool _loadingProductsPagination = false.obs;
  final RxList<ProductEntity> _products = <ProductEntity>[].obs;
  final Rxn<ApiErrorType> _errorProduct = Rxn<ApiErrorType>();
  final RxBool _loadingSlider = false.obs;
  final RxList<SliderEntity> _sliders = <SliderEntity>[].obs;
  final Rxn<ApiErrorType> _errorSlider = Rxn<ApiErrorType>();

  int get currentSliderIndex => _currentSliderIndex.value;

  List<CategoryEntity> get categories => _categories;

  CategoryEntity get selectedCategory => _selectedCategory.value;

  bool get loadingProducts => _loadingProducts.value;

  bool get loadingProductsPagination => _loadingProductsPagination.value;

  List<ProductEntity> get products => _products;

  ApiErrorType? get errorProduct => _errorProduct.value;

  bool get loadingSlider => _loadingSlider.value;

  List<SliderEntity> get sliders => _sliders;

  ApiErrorType? get errorSlider => _errorSlider.value;

  set currentSliderIndex(int value) => _currentSliderIndex.value = value;

  set categories(List<CategoryEntity> value) => _categories.value = value;

  set selectedCategory(CategoryEntity value) => _selectedCategory.value = value;

  set loadingProducts(bool value) => _loadingProducts.value = value;

  set loadingProductsPagination(bool value) =>
      _loadingProductsPagination.value = value;

  set products(List<ProductEntity> value) => _products.value = value;

  set errorProduct(ApiErrorType? value) => _errorProduct.value = value;

  set loadingSlider(bool value) => _loadingSlider.value = value;

  set sliders(List<SliderEntity> value) => _sliders.value = value;

  set errorSlider(ApiErrorType? value) => _errorSlider.value = value;

  void onSliderChanged(int index) {
    currentSliderIndex = index;
  }

  void onChangeSelectedCategory(CategoryEntity category) async {
    selectedCategory = category;
    loadingSlider = true;
    loadingProducts = true;
    await getCategorySlider();
    await getCategoryProduct();
  }

  Future<void> getCategoryProduct({bool isPaginate = false}) async {
    await executeApi(
      action: () async {
        if (isPaginate) {
          loadingProductsPagination = true;
        } else {
          loadingProducts = true;
          products.clear();
          page = 1;
        }
        errorProduct = null;
        final data = await _homeRepo.getProductByCategoryId(
          params: PaginationParams(page: page, size: 10),
          categoryId: selectedCategory.id,
        );
        products.addAll(data.data);
        metaEntity = data.meta;
        page++;
      },
      errorHandler: (error) => errorProduct = error.type,
      after: () {
        loadingProducts = false;
        loadingProductsPagination = false;
      },
    );
  }

  Future<void> getCategorySlider() async {
    await executeApi(
      action: () async {
        loadingSlider = true;
        errorSlider = null;
        sliders = await _homeRepo.getSliderByCategoryId(
          categoryId: selectedCategory.id,
        );
      },
      errorHandler: (error) => errorSlider = error.type,
      after: () => loadingSlider = false,
    );
  }

  @override
  void onInit() async {
    categories = Get.arguments?['categories'] ?? [];
    selectedCategory =
        Get.arguments?['selectedCategory'] ?? CategoryModel().toDomain();
    await getCategorySlider();
    await getCategoryProduct();
    scrollController.addListener(() async {
      if (scrollController.offset >=
          scrollController.position.maxScrollExtent - 100) {
        if (page <= metaEntity.page && !loadingProductsPagination) {
          await getCategoryProduct(isPaginate: true);
        }
      }
    });
    super.onInit();
  }

  @override
  void onClose() {
    scrollController.dispose();
    _currentSliderIndex.close();
    _categories.close();
    _selectedCategory.close();
    _loadingProducts.close();
    _loadingProductsPagination.close();
    _products.close();
    _errorProduct.close();
    _loadingSlider.close();
    _sliders.close();
    _errorSlider.close();
    super.onClose();
  }
}
