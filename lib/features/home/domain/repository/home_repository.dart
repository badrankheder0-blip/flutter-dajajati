import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/features/home/data/apis/home_apis.dart';
import 'package:dajajati/features/home/data/mapper/home_mapper.dart';
import 'package:dajajati/features/home/domain/entities/branch_details_entity.dart';
import 'package:dajajati/features/home/domain/entities/branch_entity.dart';
import 'package:dajajati/features/home/domain/entities/category_entity.dart';
import 'package:dajajati/features/home/domain/entities/product_entity.dart';
import 'package:dajajati/features/home/domain/entities/slider_entity.dart';
import 'package:dajajati/features/shared/data/mapper/base_pagination_mapper.dart';
import 'package:dajajati/features/shared/data/params/pagination_params.dart';
import 'package:dajajati/features/shared/domain/entities/base_pagination_entity.dart';
import 'package:get/get.dart';

abstract class HomeRepository {
  Future<BasePaginationEntity<List<ProductEntity>>> getTopSalesList({
    required PaginationParams params,
  });

  Future<BasePaginationEntity<List<CategoryEntity>>> getCategories({
    required PaginationParams params,
  });

  Future<BasePaginationEntity<List<BranchEntity>>> getBranches({
    required PaginationParams params,
  });

  Future<void> addToFavorite({required int params});

  Future<void> removeFromFavorite({required int params});

  Future<List<ProductEntity>> getFavoriteProducts();

  Future<BasePaginationEntity<List<ProductEntity>>> getProductByCategoryId({
    required PaginationParams params,
    required int categoryId,
  });

  Future<List<SliderEntity>> getSliderByCategoryId({
    required int categoryId,
  });

  Future<ProductEntity> getProductById({required int params});

  Future<List<SliderEntity>> getHomeSlider();

  Future<BranchDetailsEntity> getBranchDetails({required int params});
}

class HomeRepositoryImpl extends HomeRepository {
  final _homeApis = Get.find<HomeApis>();

  @override
  Future<BasePaginationEntity<List<ProductEntity>>> getTopSalesList({
    required PaginationParams params,
  }) async {
    return await handleRepoData(() async {
      final response = await _homeApis.getTopSalesList(params: params);
      return response.toDomain(
        (data) => data.map((e) => e.toDomain()).toList(),
        const [],
      );
    });
  }

  @override
  Future<BasePaginationEntity<List<CategoryEntity>>> getCategories({
    required PaginationParams params,
  }) async {
    return await handleRepoData(() async {
      final response = await _homeApis.getCategories(params: params);
      return response.toDomain(
        (data) => data.map((e) => e.toDomain()).toList(),
        const [],
      );
    });
  }

  @override
  Future<BasePaginationEntity<List<BranchEntity>>> getBranches({
    required PaginationParams params,
  }) async {
    return await handleRepoData(() async {
      final response = await _homeApis.getBranches(params: params);
      return response.toDomain(
        (data) => data.map((e) => e.toDomain()).toList(),
        const [],
      );
    });
  }

  @override
  Future<void> addToFavorite({required int params}) async {
    return await handleRepoData(() async {
      await _homeApis.addToFavorite(params: params);
    });
  }

  @override
  Future<void> removeFromFavorite({required int params}) async {
    return await handleRepoData(() async {
      await _homeApis.removeFromFavorite(params: params);
    });
  }

  @override
  Future<List<ProductEntity>> getFavoriteProducts() async {
    return await handleRepoData(() async {
      final response = await _homeApis.getFavoriteProducts();
      return response?.map((e) => e.toDomain()).toList() ?? [];
    });
  }

  @override
  Future<BasePaginationEntity<List<ProductEntity>>> getProductByCategoryId({
    required PaginationParams params,
    required int categoryId,
  }) async {
    return await handleRepoData(() async {
      final response = await _homeApis.getProductByCategoryId(
        params: params,
        categoryId: categoryId,
      );
      return response.toDomain(
        (data) => data.map((e) => e.toDomain()).toList(),
        const [],
      );
    });
  }

  @override
  Future<List<SliderEntity>> getSliderByCategoryId({
    required int categoryId,
  }) async {
    return await handleRepoData(() async {
      final response = await _homeApis.getSliderByCategoryId(
        categoryId: categoryId,
      );
      return response?.map((e) => e.toDomain()).toList() ?? [];
    });
  }

  @override
  Future<ProductEntity> getProductById({required int params}) async {
    return await handleRepoData(() async {
      final response = await _homeApis.getProductById(params: params);
      return response.toDomain();
    });
  }

  @override
  Future<List<SliderEntity>> getHomeSlider() async {
    return await handleRepoData(() async {
      final response = await _homeApis.getHomeSlider();
      return response?.map((e) => e.toDomain()).toList() ?? [];
    });
  }

  @override
  Future<BranchDetailsEntity> getBranchDetails({required int params}) async {
    return await handleRepoData(() async {
      final response = await _homeApis.getBranchDetails(params: params);
      return response.toDomain();
    });
  }
}
