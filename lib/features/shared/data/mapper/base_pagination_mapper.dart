import 'package:dajajati/features/notifications/data/enum/notification_type.dart';
import 'package:dajajati/features/notifications/data/mapper/notification_mapper.dart';
import 'package:dajajati/features/notifications/data/models/notification_model.dart';
import 'package:dajajati/features/shared/data/models/app_icon_model.dart';
import 'package:dajajati/features/shared/data/models/base_pagination_model.dart';
import 'package:dajajati/features/shared/data/models/popup_model.dart';
import 'package:dajajati/features/shared/data/models/splash_model.dart';
import 'package:dajajati/features/shared/domain/entities/app_icon_entity.dart';
import 'package:dajajati/features/shared/domain/entities/base_pagination_entity.dart';
import 'package:dajajati/features/shared/domain/entities/popup_entity.dart';
import 'package:dajajati/features/shared/domain/entities/splash_entity.dart';

extension BasePaginationMapper<T> on BasePaginationModel<T> {
  BasePaginationEntity<R> toDomain<R>(
    R Function(T data) mapper,
    R defaultValue,
  ) {
    return BasePaginationEntity<R>(
      data: data != null ? mapper(data as T) : defaultValue,
      meta: meta?.toDomain() ?? MetaModel().toDomain(),
    );
  }
}

extension MetaMapper on MetaModel? {
  MetaEntity toDomain() {
    return MetaEntity(
      total: this?.total ?? 0,
      page: this?.page ?? 0,
      size: this?.size ?? 0,
      totalPages: this?.totalPages ?? 0,
    );
  }
}

extension AppIconMapper on AppIconModel? {
  AppIconEntity toDomain() {
    return AppIconEntity(
      id: this?.id ?? 0,
      name: this?.name ?? '',
      iconUrl: this?.iconUrl ?? '',
    );
  }
}

extension PopupMapper on PopupModel? {
  PopupEntity toDomain() {
    return PopupEntity(
      id: this?.id ?? 0,
      title: this?.title ?? '',
      body: this?.body ?? '',
      buttonText: this?.buttonText ?? '',
      targetPage: this?.targetPage ?? '',
      imageUrl: this?.imageUrl ?? '',
      type: this?.type ?? NotificationType.other,
      data: this?.data?.toDomain() ?? NotificationPaylodModel().toDomain(),
    );
  }
}

extension SplashMappe on SplashModel? {
  SplashEntity toDomain() {
    return SplashEntity(
      id: this?.id ?? 0,
      name: this?.name ?? '',
      mediaUrl: this?.mediaUrl ?? '',
      mediaType: this?.mediaType ?? '',
      link: this?.link ?? '',
      order: this?.order ?? 0,
    );
  }
}
