import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/services/shared_prefs_service.dart';
import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:dajajati/features/home/controllers/home_controller.dart';
import 'package:dajajati/features/home/data/mapper/home_mapper.dart';
import 'package:dajajati/features/home/data/models/product_model.dart';
import 'package:dajajati/features/home/domain/entities/category_entity.dart';
import 'package:dajajati/features/home/domain/entities/product_entity.dart';
import 'package:dajajati/features/search/data/params/search_params.dart';
import 'package:dajajati/features/search/domain/repository/search_repository.dart';
import 'package:dajajati/features/shared/data/mapper/base_pagination_mapper.dart';
import 'package:dajajati/features/shared/data/models/base_pagination_model.dart';
import 'package:dajajati/features/shared/data/params/pagination_params.dart';
import 'package:dajajati/features/shared/domain/entities/base_pagination_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ProductSearchController extends GetxController with ApiHelperMixin {
  final scrollController = ScrollController();
  final _homeController = Get.find<HomeController>();
  final _cartController = Get.find<CartController>();
  late TextEditingController searchController;
  final _searchRepo = Get.find<SearchRepository>();
  final _sharedPref = Get.find<SharedPrefsService>();
  int searchPage = 1;
  MetaEntity searchMeta = MetaModel().toDomain();

  final RxBool _isFiledNotEmpty = false.obs;

  final RxList<CategoryEntity> _categories = <CategoryEntity>[].obs;

  final Rxn<CategoryEntity> _selectedCategory = Rxn<CategoryEntity>();

  final RxBool _loadingMostSearch = false.obs;

  final RxList<ProductEntity> _mostSearchProducts = <ProductEntity>[].obs;

  final RxBool _loadingSearch = false.obs;
  final RxBool _loadingSearchPagination = false.obs;
  final RxList<ProductEntity> _products = <ProductEntity>[].obs;
  final Rxn<ApiErrorType> _errorSearch = Rxn<ApiErrorType>();

  final RxList<ProductEntity> _mySearchList = <ProductEntity>[].obs;
  final RxBool _loadingMySearchList = false.obs;
  final RxBool _isAfterSearch = false.obs;

  CategoryEntity? get selectedCategory => _selectedCategory.value;

  bool get isFiledNotEmpty => _isFiledNotEmpty.value;

  List<CategoryEntity> get categories =>
      _categories.value = _homeController.categories;

  bool get loadingMostSearch => _loadingMostSearch.value;

  List<ProductEntity> get mostSearchProducts => _mostSearchProducts;

  bool get loadingSearch => _loadingSearch.value;

  bool get loadingSearchPagination => _loadingSearchPagination.value;

  List<ProductEntity> get products => _products;

  List<ProductEntity> get mySearchList => _mySearchList;

  ApiErrorType? get errorSearch => _errorSearch.value;

  bool get loadingMySearchList => _loadingMySearchList.value;

  bool get isAfterSearch => _isAfterSearch.value;

  set isFiledNotEmpty(bool value) => _isFiledNotEmpty.value = value;

  set selectedCategory(CategoryEntity? value) =>
      _selectedCategory.value = value;

  set loadingMostSearch(bool value) => _loadingMostSearch.value = value;

  set mostSearchProducts(List<ProductEntity> value) =>
      _mostSearchProducts.value = value;

  set loadingSearch(bool value) => _loadingSearch.value = value;

  set loadingSearchPagination(bool value) =>
      _loadingSearchPagination.value = value;

  set products(List<ProductEntity> value) => _products.value = value;

  set mySearchList(List<ProductEntity> value) => _mySearchList.value = value;

  set errorSearch(ApiErrorType? value) => _errorSearch.value = value;

  set loadingMySearchList(bool value) => _loadingMySearchList.value = value;

  set isAfterSearch(bool value) => _isAfterSearch.value = value;

  void onCategorySelected(CategoryEntity item) {
    if (selectedCategory?.id == item.id) {
      selectedCategory = null;
    } else {
      selectedCategory = item;
    }
    getSearchProducts();
  }

  Future<void> getMostSearchProducts() async {
    if (loadingMostSearch) return;
    await executeApi(
      action: () async {
        loadingMostSearch = true;
        mostSearchProducts.clear();
        final params = PaginationParams(page: 1, size: 20);
        final data = await _searchRepo.getMostSearchedProducts(params: params);
        mostSearchProducts.addAll(data.data);
      },
      after: () {
        loadingMostSearch = false;
      },
    );
  }

  Future<void> getSearchProducts({bool isPaginate = false}) async {
    if (loadingSearch) return;
    if (searchController.text.isNotEmpty) {
      if (!mySearchList.any(
        (element) => element.name == searchController.text,
      )) {
        _sharedPref.saveStringList(searchController.text);
        mySearchList.add(ProductModel(name: searchController.text).toDomain());
      }
    }
    await executeApi(
      action: () async {
        if (isPaginate) {
          loadingSearchPagination = true;
        } else {
          loadingSearch = true;
          products.clear();
          searchPage = 1;
        }
        errorSearch = null;
        final params = SearchParams(
          page: searchPage,
          size: 20,
          categoryId: selectedCategory?.id,
          q: searchController.text.isNotEmpty ? searchController.text : null,
          branchId: _cartController.selectedBranch?.id,
        );
        final data = await _searchRepo.searchForProduct(params: params);
        products.addAll(data.data);
        searchMeta = data.meta;
        searchPage++;
        isAfterSearch = true;
      },
      errorHandler: (error) => errorSearch = error.type,
      after: () {
        loadingSearchPagination = false;
        loadingSearch = false;
      },
    );
  }

  Future<void> refreshSearchPage() async {
    getMostSearchProducts();
    getMySearchList();
  }

  void onTapMostSearch(ProductEntity item) {
    searchController.text = item.name;
    getSearchProducts();
  }

  void getMySearchList() async {
    loadingMySearchList = true;
    await Future.delayed(const Duration(seconds: 1));
    mySearchList.clear();
    mySearchList.addAll(
      _sharedPref
          .getStringList()
          .map((e) => ProductModel(name: e).toDomain())
          .toList(),
    );
    loadingMySearchList = false;
  }

  Future<void> clearSearchList() async {
    loadingMySearchList = true;
    await _sharedPref.clearStringList();
    getMySearchList();
  }

  void clearSearch() {
    searchController.clear();
    isAfterSearch = false;
  }

  @override
  void onInit() {
    searchController = TextEditingController();
    searchController.addListener(() {
      isFiledNotEmpty = searchController.text.length > 2;
    });
    scrollController.addListener(() async {
      if (scrollController.offset >=
          scrollController.position.maxScrollExtent - 100) {
        if (searchPage <= searchMeta.totalPages && !loadingSearchPagination) {
          await getSearchProducts(isPaginate: true);
        }
      }
    });
    refreshSearchPage();
    super.onInit();
  }

  @override
  void onClose() {
    searchController.dispose();
    scrollController.dispose();
    _isFiledNotEmpty.close();
    _categories.close();
    _selectedCategory.close();
    _loadingMostSearch.close();
    _mostSearchProducts.close();
    _loadingSearch.close();
    _loadingSearchPagination.close();
    _products.close();
    _errorSearch.close();
    _mySearchList.close();
    _loadingMySearchList.close();
    _isAfterSearch.close();
    super.onClose();
  }
}
