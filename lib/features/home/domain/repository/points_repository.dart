import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/features/home/data/apis/points_apis.dart';
import 'package:dajajati/features/home/data/mapper/home_mapper.dart';
import 'package:dajajati/features/home/domain/entities/point_progress_entity.dart';
import 'package:dajajati/features/home/domain/entities/point_store_entity.dart';
import 'package:dajajati/features/home/domain/entities/redeem_code_entity.dart';
import 'package:get/get.dart';

abstract class PointsRepository {
  Future<PointProgressEntity> getPointProgress();

  Future<List<PointStoreEntity>> getPointStores();

  Future<RedeemCodeEntity> redeemCode({required int id});
}

class PointsRepositoryImpl extends PointsRepository {
  final _pointsApis = Get.find<PointsApis>();

  @override
  Future<PointProgressEntity> getPointProgress() async {
    return await handleRepoData(() async {
      final response = await _pointsApis.getPointProgress();
      return response.toDomain();
    });
  }

  @override
  Future<List<PointStoreEntity>> getPointStores() async {
    return await handleRepoData(() async {
      final response = await _pointsApis.getPointStores();
      return response?.map((e) => e.toDomain()).toList() ?? [];
    });
  }

  @override
  Future<RedeemCodeEntity> redeemCode({required int id}) async {
    return await handleRepoData(() async {
      final response = await _pointsApis.redeemCode(id: id);
      return response.toDomain();
    });
  }
}
