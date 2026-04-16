import 'package:dajajati/app/core/http/end_points.dart';
import 'package:dajajati/features/auth/data/models/user_model.dart';
import 'package:dajajati/features/profile/data/models/balance_model.dart';
import 'package:dajajati/features/profile/data/models/faqs_model.dart';
import 'package:dajajati/features/profile/data/models/my_codes_model.dart';
import 'package:dajajati/features/profile/data/models/referral_model.dart';
import 'package:dajajati/features/profile/data/models/support_model.dart';
import 'package:dajajati/features/profile/data/models/terms_and_condition_model.dart';
import 'package:dajajati/features/profile/data/models/vip_discount_model.dart';
import 'package:dajajati/features/profile/data/params/edit_profile_params.dart';
import 'package:dajajati/features/profile/data/params/join_dajajati_params.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'profile_apis.g.dart';

@RestApi()
abstract class ProfileApis {
  factory ProfileApis(Dio dio, {String baseUrl}) = _ProfileApis;

  @GET(EndPoints.profile)
  Future<UserModel?> getProfile();

  @PUT(EndPoints.profile)
  Future<UserModel?> editProfile({@Body() required EditProfileParams params});

  @GET(EndPoints.faqs)
  Future<List<FaqsModel>?> getFaqs();

  @GET(EndPoints.balance)
  Future<BalanceModel?> getBalacne();

  @GET(EndPoints.myCodes)
  Future<List<MyCodesModel>?> getMyCodes();

  @GET(EndPoints.support)
  Future<List<SupportModel>?> getSupport();

  @POST(EndPoints.joinUs)
  Future<void> joinDajajatiTeam({@Body() required JoinDajajatiParams params});

  @GET(EndPoints.terms)
  Future<TermsAndConditionModel?> getTerms();

  @GET(EndPoints.vipOffer)
  Future<VipDiscountModel?> getVipOffer();

  @GET(EndPoints.getReferral)
  Future<ReferralModel?> getReferral();

  @DELETE(EndPoints.deleteAccount)
  Future<void> deleteAccount();
}
