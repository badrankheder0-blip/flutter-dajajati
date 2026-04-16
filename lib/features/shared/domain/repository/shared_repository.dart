import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/features/shared/data/apis/shared_apis.dart';
import 'package:dajajati/features/shared/data/mapper/base_pagination_mapper.dart';
import 'package:dajajati/features/shared/data/models/app_icon_model.dart';
import 'package:dajajati/features/shared/data/models/popup_model.dart';
import 'package:dajajati/features/shared/domain/entities/app_icon_entity.dart';
import 'package:dajajati/features/shared/domain/entities/popup_entity.dart';
import 'package:dajajati/features/shared/domain/entities/splash_entity.dart';
import 'package:get/get.dart';

abstract class SharedRepository {
  Future<SplashEntity> getSplashs();

  Future<AppIconEntity> getAppIcon();

  Future<PopupEntity> getPopUp();
}

class SharedRepositoryImpl extends SharedRepository {
  final _sharedApis = Get.find<SharedApis>();

  @override
  Future<AppIconEntity> getAppIcon() async {
    return await handleRepoData(() async {
      final response = await _sharedApis.getAppIcon();
      return response?.toDomain() ?? AppIconModel().toDomain();
    });
  }

  @override
  Future<PopupEntity> getPopUp() async {
    return await handleRepoData(() async {
      final response = await _sharedApis.getPopUp();
      return response?.toDomain() ?? PopupModel().toDomain();
    });
  }

  @override
  Future<SplashEntity> getSplashs() async {
    return await handleRepoData(() async {
      final response = await _sharedApis.getSplashs();
      return response.toDomain();
    });
  }
}
