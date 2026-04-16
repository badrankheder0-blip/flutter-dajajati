import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/app/core/services/shared_prefs_service.dart';
import 'package:dajajati/features/auth/data/mapper/auth_mapper.dart';
import 'package:dajajati/features/auth/domain/entities/user_entity.dart';
import 'package:dajajati/features/profile/data/apis/profile_apis.dart';
import 'package:dajajati/features/profile/data/mapper/profile_mapper.dart';
import 'package:dajajati/features/profile/data/params/edit_profile_params.dart';
import 'package:dajajati/features/profile/data/params/join_dajajati_params.dart';
import 'package:dajajati/features/profile/domain/entities/balance_entity.dart';
import 'package:dajajati/features/profile/domain/entities/faqs_entity.dart';
import 'package:dajajati/features/profile/domain/entities/my_codes_entity.dart';
import 'package:dajajati/features/profile/domain/entities/referral_entity.dart';
import 'package:dajajati/features/profile/domain/entities/support_entity.dart';
import 'package:dajajati/features/profile/domain/entities/terms_and_condition_entity.dart';
import 'package:dajajati/features/profile/domain/entities/vip_discount_entity.dart';
import 'package:get/get.dart';

abstract class ProfileRepository {
  Future<UserEntity> getProfile();

  Future<UserEntity> editProfile({required EditProfileParams params});

  Future<List<FaqsEntity>> getFaqs();

  Future<BalanceEntity> getBalacne();

  Future<List<MyCodesEntity>> getMyCodes();

  Future<List<SupportEntity>> getSupport();

  Future<void> joinDajajatiTeam({required JoinDajajatiParams params});

  Future<TermsAndConditionEntity> getTerms();

  Future<VipDiscountEntity> getVipOffer();

  Future<ReferralEntity> getReferral();

  Future<void> deleteAccount();
}

class ProfileRepositoryImpl extends ProfileRepository {
  final _profileApis = Get.find<ProfileApis>();
  final _sharedPrefs = Get.find<SharedPrefsService>();

  @override
  Future<UserEntity> getProfile() async {
    return await handleRepoData(() async {
      final response = await _profileApis.getProfile();
      final data = response.toDomain();
      _sharedPrefs.setUserToLocal(data);
      return data;
    });
  }

  @override
  Future<UserEntity> editProfile({required EditProfileParams params}) async {
    return await handleRepoData(() async {
      final response = await _profileApis.editProfile(params: params);
      final data = response.toDomain();
      _sharedPrefs.setUserToLocal(data);
      return data;
    });
  }

  @override
  Future<List<FaqsEntity>> getFaqs() async {
    return await handleRepoData(() async {
      final response = await _profileApis.getFaqs();
      return response?.map((e) => e.toDomain()).toList() ?? [];
    });
  }

  @override
  Future<BalanceEntity> getBalacne() async {
    return await handleRepoData(() async {
      final response = await _profileApis.getBalacne();
      return response.toDomain();
    });
  }

  @override
  Future<List<MyCodesEntity>> getMyCodes() async {
    return await handleRepoData(() async {
      final response = await _profileApis.getMyCodes();
      return response?.map((e) => e.toDomain()).toList() ?? [];
    });
  }

  @override
  Future<List<SupportEntity>> getSupport() async {
    return await handleRepoData(() async {
      final response = await _profileApis.getSupport();
      return response?.map((e) => e.toDomain()).toList() ?? [];
    });
  }

  @override
  Future<void> joinDajajatiTeam({required JoinDajajatiParams params}) async {
    return await handleRepoData(() async {
      await _profileApis.joinDajajatiTeam(params: params);
    });
  }

  @override
  Future<TermsAndConditionEntity> getTerms() async {
    return await handleRepoData(() async {
      final response = await _profileApis.getTerms();
      return response.toDomain();
    });
  }

  @override
  Future<VipDiscountEntity> getVipOffer() async {
    return await handleRepoData(() async {
      final response = await _profileApis.getVipOffer();
      return response.toDomain();
    });
  }

  @override
  Future<ReferralEntity> getReferral() async {
    return await handleRepoData(() async {
      final response = await _profileApis.getReferral();
      return response.toDomain();
    });
  }

  @override
  Future<void> deleteAccount() async {
    return await handleRepoData(() async {
      await _profileApis.deleteAccount();
    });
  }
}
