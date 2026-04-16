import 'package:dajajati/app/core/http/end_points.dart';
import 'package:dajajati/features/auth/data/models/login_model.dart';
import 'package:dajajati/features/auth/data/models/refresh_token_model.dart';
import 'package:dajajati/features/auth/data/models/user_model.dart';
import 'package:dajajati/features/auth/data/params/login_params.dart';
import 'package:dajajati/features/auth/data/params/refresh_token_params.dart';
import 'package:dajajati/features/auth/data/params/register_params.dart';
import 'package:dajajati/features/auth/data/params/send_otp_params.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_apis.g.dart';

@RestApi()
abstract class AuthApis {
  factory AuthApis(Dio dio, {String baseUrl}) = _AuthApis;

  @POST(EndPoints.login)
  Future<LoginModel?> login({@Body() required LoginParams params});

  @POST(EndPoints.register)
  Future<void> register({@Body() required RegisterParams params});

  @POST(EndPoints.sendOtp)
  Future<void> sendOtp({@Body() required SendOtpParams params});

  @POST(EndPoints.logout)
  Future<void> logout();

  @POST(EndPoints.refreshToken)
  Future<RefreshTokenModel?> refreshToken({
    @Body() required RefreshTokenParams params,
  });

  @GET(EndPoints.authMe)
  Future<UserModel?> authMe();
}
