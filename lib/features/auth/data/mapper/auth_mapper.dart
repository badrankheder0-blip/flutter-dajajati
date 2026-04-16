import 'package:dajajati/features/auth/data/enum/gender_type.dart';
import 'package:dajajati/features/auth/data/enum/user_type.dart';
import 'package:dajajati/features/auth/data/models/login_model.dart';
import 'package:dajajati/features/auth/data/models/refresh_token_model.dart';
import 'package:dajajati/features/auth/data/models/user_model.dart';
import 'package:dajajati/features/auth/domain/entities/login_entity.dart';
import 'package:dajajati/features/auth/domain/entities/refresh_token_entity.dart';
import 'package:dajajati/features/auth/domain/entities/user_entity.dart';

extension LoginMapper on LoginModel? {
  LoginEntity toDomain() {
    return LoginEntity(
      accessToken: this?.accessToken ?? '',
      refreshToken: this?.refreshToken ?? '',
    );
  }
}

extension AuthUserMapper on UserModel? {
  UserEntity toDomain() {
    return UserEntity(
      id: this?.id ?? '',
      name: this?.name ?? '',
      countryCode: this?.countryCode ?? '',
      phoneNumber: this?.phoneNumber ?? '',
      email: this?.email ?? '',
      type: this?.type ?? UserType.customer,
      gender: this?.gender ?? GenderType.male,
      dateOfBirth: this?.dateOfBirth ?? '',
      points: this?.points ?? 0,
      referralCode: this?.referralCode ?? '',
      aiRating: this?.aiRating ?? false,
    );
  }
}

extension RefreshTokenMapper on RefreshTokenModel? {
  RefreshTokenEntity toDomain() {
    return RefreshTokenEntity(
      refreshToken: this?.refreshToken ?? '',
      accessToken: this?.accessToken ?? '',
    );
  }
}
