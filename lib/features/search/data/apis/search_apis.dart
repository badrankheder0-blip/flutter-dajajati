import 'package:dajajati/app/core/http/end_points.dart';
import 'package:dajajati/features/home/data/models/product_model.dart';
import 'package:dajajati/features/search/data/params/search_params.dart';
import 'package:dajajati/features/shared/data/models/base_pagination_model.dart';
import 'package:dajajati/features/shared/data/params/pagination_params.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'search_apis.g.dart';

@RestApi()
abstract class SearchApis {
  factory SearchApis(Dio dio, {String baseUrl}) = _SearchApis;

  @GET(EndPoints.search)
  Future<BasePaginationModel<List<ProductModel>>> searchForProduct({
    @Queries() required SearchParams params,
  });

  @GET(EndPoints.mostSearch)
  Future<BasePaginationModel<List<ProductModel>>> getMostSearchedProducts({
    @Queries() required PaginationParams params,
  });
}
