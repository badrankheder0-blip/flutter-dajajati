import 'package:dajajati/app/core/http/end_points.dart';
import 'package:dajajati/features/shared/data/models/app_icon_model.dart';
import 'package:dajajati/features/shared/data/models/popup_model.dart';
import 'package:dajajati/features/shared/data/models/splash_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'shared_apis.g.dart';

@RestApi()
abstract class SharedApis {
  factory SharedApis(Dio dio, {String baseUrl}) = _SharedApis;

  @GET(EndPoints.splashs)
  Future<SplashModel?> getSplashs();

  @GET(EndPoints.appIcon)
  Future<AppIconModel?> getAppIcon();

  @GET(EndPoints.popup)
  Future<PopupModel?> getPopUp();
}
