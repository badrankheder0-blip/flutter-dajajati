import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/features/home/data/mapper/home_mapper.dart';
import 'package:dajajati/features/home/domain/entities/product_entity.dart';
import 'package:dajajati/features/search/data/apis/search_apis.dart';
import 'package:dajajati/features/search/data/params/search_params.dart';
import 'package:dajajati/features/shared/data/mapper/base_pagination_mapper.dart';
import 'package:dajajati/features/shared/data/params/pagination_params.dart';
import 'package:dajajati/features/shared/domain/entities/base_pagination_entity.dart';
import 'package:get/get.dart';

abstract class SearchRepository {
  Future<BasePaginationEntity<List<ProductEntity>>> searchForProduct({
    required SearchParams params,
  });

  Future<BasePaginationEntity<List<ProductEntity>>> getMostSearchedProducts({
    required PaginationParams params,
  });
}

class SearchRepositoryImpl extends SearchRepository {
  final _searchApis = Get.find<SearchApis>();

  @override
  Future<BasePaginationEntity<List<ProductEntity>>> getMostSearchedProducts({
    required PaginationParams params,
  }) async {
    return await handleRepoData(() async {
      final response = await _searchApis.getMostSearchedProducts(
        params: params,
      );
      return response.toDomain(
        (data) => data.map((e) => e.toDomain()).toList(),
        const [],
      );
    });
  }

  @override
  Future<BasePaginationEntity<List<ProductEntity>>> searchForProduct({
    required SearchParams params,
  }) async {
    return await handleRepoData(() async {
      final response = await _searchApis.searchForProduct(params: params);
      return response.toDomain(
        (data) => data.map((e) => e.toDomain()).toList(),
        const [],
      );
    });
  }
}
