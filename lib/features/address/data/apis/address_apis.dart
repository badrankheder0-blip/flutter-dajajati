import 'package:dajajati/app/core/http/end_points.dart';
import 'package:dajajati/features/address/data/models/address_model.dart';
import 'package:dajajati/features/address/data/params/address_params.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'address_apis.g.dart';

@RestApi()
abstract class AddressApis {
  factory AddressApis(Dio dio, {String baseUrl}) = _AddressApis;

  @POST(EndPoints.usersAddresses)
  Future<void> addNewAddress({@Body() required AddressParams params});

  @GET(EndPoints.usersAddresses)
  Future<List<AddressModel>?> getMyAddress();

  @DELETE(EndPoints.deleteAddress)
  Future<void> deleteAddress({@Path('id') required int params});
}
