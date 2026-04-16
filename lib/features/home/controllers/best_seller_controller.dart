import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/home/domain/entities/product_entity.dart';
import 'package:dajajati/features/home/domain/repository/home_repository.dart';
import 'package:dajajati/features/shared/data/mapper/base_pagination_mapper.dart';
import 'package:dajajati/features/shared/data/models/base_pagination_model.dart';
import 'package:dajajati/features/shared/data/params/pagination_params.dart';
import 'package:dajajati/features/shared/domain/entities/base_pagination_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class BestSellerController extends GetxController with ApiHelperMixin {
  final ScrollController scrollController = ScrollController();
  final _homeRepo = Get.find<HomeRepository>();

  int page = 1;
  MetaEntity meta = MetaModel().toDomain();

  final RxBool _loadingMostSelles = false.obs;
  final RxBool _loadingMostSellesPaginate = false.obs;
  final RxList<ProductEntity> _mostSelles = <ProductEntity>[].obs;
  final Rxn<ApiErrorType> _errorMostSelles = Rxn<ApiErrorType>();

  bool get loadingMostSelles => _loadingMostSelles.value;

  bool get loadingMostSellesPaginate => _loadingMostSellesPaginate.value;

  List<ProductEntity> get mostSelles => _mostSelles;

  ApiErrorType? get errorMostSelles => _errorMostSelles.value;

  set loadingMostSelles(bool value) => _loadingMostSelles.value = value;

  set loadingMostSellesPaginate(bool value) =>
      _loadingMostSellesPaginate.value = value;

  set mostSelles(List<ProductEntity> value) => _mostSelles.value = value;

  set errorMostSelles(ApiErrorType? value) => _errorMostSelles.value = value;

  Future<void> getMostSellesProduct({bool isPaginate = false}) async {
    await executeApi(
      action: () async {
        if (isPaginate) {
          loadingMostSellesPaginate = true;
        } else {
          loadingMostSelles = true;
          page = 1;
          mostSelles.clear();
        }
        errorMostSelles = null;
        final params = PaginationParams(page: page, size: 10);
        final data = await _homeRepo.getTopSalesList(params: params);
        mostSelles.addAll(data.data);
        meta = data.meta;
        page++;
      },
      errorHandler: (error) => errorMostSelles = error.type,
      after: () {
        loadingMostSelles = false;
        loadingMostSellesPaginate = false;
      },
    );
  }

  @override
  void onInit() async {
    mostSelles = Get.arguments;
    if (mostSelles.isNotEmpty) {
      page++;
    } else {
      await getMostSellesProduct();
    }

    scrollController.addListener(() async {
      if (scrollController.offset >=
          scrollController.position.maxScrollExtent - 100) {
        if (page <= meta.totalPages && !loadingMostSellesPaginate) {
          await getMostSellesProduct(isPaginate: true);
        }
      }
    });

    super.onInit();
  }

  @override
  void onClose() {
    scrollController.dispose();
    _loadingMostSelles.close();
    _loadingMostSellesPaginate.close();
    _mostSelles.close();
    _errorMostSelles.close();
    super.onClose();
  }
}
