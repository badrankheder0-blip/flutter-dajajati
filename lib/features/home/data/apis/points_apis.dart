import 'package:dajajati/app/core/http/end_points.dart';
import 'package:dajajati/features/home/data/models/point_progress_model.dart';
import 'package:dajajati/features/home/data/models/point_store_model.dart';
import 'package:dajajati/features/home/data/models/redeem_code_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'points_apis.g.dart';

@RestApi()
abstract class PointsApis {
  factory PointsApis(Dio dio, {String baseUrl}) = _PointsApis;

  @GET(EndPoints.pointProgress)
  Future<PointProgressModel?> getPointProgress();

  @GET(EndPoints.pointStores)
  Future<List<PointStoreModel>?> getPointStores();

  @POST(EndPoints.redeemCode)
  Future<RedeemCodeModel?> redeemCode({@Field('rewardId') required int id});
}
