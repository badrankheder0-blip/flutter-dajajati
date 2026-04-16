import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/features/auth/data/api/auth_apis.dart';
import 'package:dajajati/features/auth/data/mapper/auth_mapper.dart';
import 'package:dajajati/features/auth/data/params/login_params.dart';
import 'package:dajajati/features/auth/data/params/refresh_token_params.dart';
import 'package:dajajati/features/auth/data/params/register_params.dart';
import 'package:dajajati/features/auth/data/params/send_otp_params.dart';
import 'package:dajajati/features/auth/domain/entities/login_entity.dart';
import 'package:dajajati/features/auth/domain/entities/user_entity.dart';
import 'package:dajajati/features/auth/domain/entities/refresh_token_entity.dart';
import 'package:get/get.dart';

abstract class AuthRepository {
  Future<LoginEntity> login({required LoginParams params});

  Future<void> register(RegisterParams params);

  Future<void> sendOtp({required SendOtpParams params});

  Future<void> logout();

  Future<RefreshTokenEntity> refreshToken({required RefreshTokenParams params});

  Future<UserEntity> authMe();
}

class AuthRepositoryImpl extends AuthRepository {
  final _authApis = Get.find<AuthApis>();

  @override
  Future<LoginEntity> login({required LoginParams params}) async {
    return await handleRepoData(() async {
      final response = await _authApis.login(params: params);
      return response.toDomain();
    });
  }

  @override
  Future<void> register(RegisterParams params) async {
    return await handleRepoData(() async {
      await _authApis.register(params: params);
    });
  }

  @override
  Future<void> sendOtp({required SendOtpParams params}) async {
    return await handleRepoData(() async {
      await _authApis.sendOtp(params: params);
    });
  }

  @override
  Future<UserEntity> authMe() async {
    return await handleRepoData(() async {
      final response = await _authApis.authMe();
      return response.toDomain();
    });
  }

  @override
  Future<void> logout() async {
    return await handleRepoData(() async {
      await _authApis.logout();
    });
  }

  @override
  Future<RefreshTokenEntity> refreshToken({
    required RefreshTokenParams params,
  }) async {
    return await handleRepoData(() async {
      final response = await _authApis.refreshToken(params: params);
      return response.toDomain();
    });
  }
}
