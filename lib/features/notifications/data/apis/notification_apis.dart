import 'package:dajajati/app/core/http/end_points.dart';
import 'package:dajajati/features/notifications/data/models/notification_count_model.dart';
import 'package:dajajati/features/notifications/data/models/notification_model.dart';
import 'package:dajajati/features/shared/data/models/base_pagination_model.dart';
import 'package:dajajati/features/shared/data/params/pagination_params.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'notification_apis.g.dart';

@RestApi()
abstract class NotificationApis {
  factory NotificationApis(Dio dio, {String baseUrl}) = _NotificationApis;

  @GET(EndPoints.notification)
  Future<BasePaginationModel<List<NotificationModel>>> getNotifications({
    @Queries() required PaginationParams params,
  });

  @POST(EndPoints.readNotification)
  Future<void> readNotification({@Path('id') required int id});

  @POST(EndPoints.updateFcmToken)
  Future<void> updateFcmToken({@Field('fcmToken') required String token});

  @GET(EndPoints.notificationCount)
  Future<NotificationCountModel?> notificationCount();
}
