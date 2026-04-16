import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/features/notifications/data/apis/notification_apis.dart';
import 'package:dajajati/features/notifications/data/mapper/notification_mapper.dart';
import 'package:dajajati/features/notifications/domain/entities/notification_count_entity.dart';
import 'package:dajajati/features/notifications/domain/entities/notification_entity.dart';
import 'package:dajajati/features/shared/data/mapper/base_pagination_mapper.dart';
import 'package:dajajati/features/shared/data/params/pagination_params.dart';
import 'package:dajajati/features/shared/domain/entities/base_pagination_entity.dart';
import 'package:get/get.dart';

abstract class NotificationRepository {
  Future<BasePaginationEntity<List<NotificationEntity>>> getNotifications({
    required PaginationParams params,
  });

  Future<void> readNotification({required int id});

  Future<void> updateFcmToken({required String token});

  Future<NotificationCountEntity> notificationCount();
}

class NotificationRepositoryImpl extends NotificationRepository {
  final _notificationApis = Get.find<NotificationApis>();

  @override
  Future<BasePaginationEntity<List<NotificationEntity>>> getNotifications({
    required PaginationParams params,
  }) async {
    return await handleRepoData(() async {
      final response = await _notificationApis.getNotifications(params: params);
      return response.toDomain(
        (data) => data.map((e) => e.toDomain()).toList(),
        [],
      );
    });
  }

  @override
  Future<void> readNotification({required int id}) async {
    return await handleRepoData(() async {
      await _notificationApis.readNotification(id: id);
    });
  }

  @override
  Future<void> updateFcmToken({required String token}) async {
    return await handleRepoData(() async {
      await _notificationApis.updateFcmToken(token: token);
    });
  }

  @override
  Future<NotificationCountEntity> notificationCount() async {
    return await handleRepoData(() async {
      final response = await _notificationApis.notificationCount();
      return response.toDomain();
    });
  }
}
