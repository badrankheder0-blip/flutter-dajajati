import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../app/core/http/end_points.dart';
import '../models/offer_model.dart';

part 'offers_apis.g.dart';

@RestApi()
abstract class OffersApis {
  factory OffersApis(Dio dio, {String baseUrl}) = _OffersApis;

  @GET(EndPoints.offersByType)
  Future<List<OfferModel>?> getOfferByType(@Path('type') String type);

  @GET(EndPoints.getOfferByID)
  Future<OfferModel?> getOfferByID(@Path('id') int id);
}
