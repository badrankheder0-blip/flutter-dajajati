import 'package:dajajati/app/core/http/end_points.dart';
import 'package:dajajati/features/home/data/models/branch_details_model.dart';
import 'package:dajajati/features/home/data/models/branch_model.dart';
import 'package:dajajati/features/home/data/models/category_model.dart';
import 'package:dajajati/features/home/data/models/product_model.dart';
import 'package:dajajati/features/home/data/models/slider_model.dart';
import 'package:dajajati/features/shared/data/models/base_pagination_model.dart';
import 'package:dajajati/features/shared/data/params/pagination_params.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'home_apis.g.dart';

@RestApi()
abstract class HomeApis {
  factory HomeApis(Dio dio, {String baseUrl}) = _HomeApis;

  @GET(EndPoints.topSales)
  Future<BasePaginationModel<List<ProductModel>>> getTopSalesList({
    @Queries() required PaginationParams params,
  });

  @GET(EndPoints.categries)
  Future<BasePaginationModel<List<CategoryModel>>> getCategories({
    @Queries() required PaginationParams params,
  });

  @GET(EndPoints.branches)
  Future<BasePaginationModel<List<BranchModel>>> getBranches({
    @Queries() required PaginationParams params,
  });

  @POST(EndPoints.favorite)
  Future<void> addToFavorite({@Field('productId') required int params});

  @DELETE(EndPoints.removeFromFavorite)
  Future<void> removeFromFavorite({@Path('productId') required int params});

  @GET(EndPoints.favorite)
  Future<List<ProductModel>?> getFavoriteProducts();

  @GET(EndPoints.productByCategory)
  Future<BasePaginationModel<List<ProductModel>>> getProductByCategoryId({
    @Queries() required PaginationParams params,
    @Path('categoryId') required int categoryId,
  });

  @GET(EndPoints.sliderByCategory)
  Future<List<SliderModel>?> getSliderByCategoryId({
    @Query('categoryId') required int categoryId,
  });

  @GET(EndPoints.productByID)
  Future<ProductModel?> getProductById({@Path('id') required int params});

  @GET(EndPoints.homeSlider)
  Future<List<SliderModel>?> getHomeSlider();

  @GET(EndPoints.branchDetails)
  Future<BranchDetailsModel?> getBranchDetails({
    @Path('id') required int params,
  });
}
