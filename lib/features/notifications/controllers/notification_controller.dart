import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/home/controllers/home_controller.dart';
import 'package:dajajati/features/notifications/domain/entities/notification_entity.dart';
import 'package:dajajati/features/notifications/domain/entities/notification_section_entity.dart';
import 'package:dajajati/features/notifications/domain/repository/notification_repository.dart';
import 'package:dajajati/features/shared/data/mapper/base_pagination_mapper.dart';
import 'package:dajajati/features/shared/data/models/base_pagination_model.dart';
import 'package:dajajati/features/shared/data/params/pagination_params.dart';
import 'package:dajajati/features/shared/domain/entities/base_pagination_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController with ApiHelperMixin {
  final scrollController = ScrollController();
  final _homeController = Get.find<HomeController>();
  final _notificationRepo = Get.find<NotificationRepository>();
  int page = 1;
  MetaEntity meta = MetaModel().toDomain();

  final RxBool _loadingNotification = false.obs;
  final RxBool _loadingNotificationPagination = false.obs;
  final RxList<NotificationSectionEntity> _notificationsSections =
      <NotificationSectionEntity>[].obs;
  final Rxn<ApiErrorType> _errorNotification = Rxn<ApiErrorType>();

  bool get loadingNotification => _loadingNotification.value;

  bool get loadingNotificationPagination =>
      _loadingNotificationPagination.value;

  List<NotificationSectionEntity> get notificationsSections =>
      _notificationsSections;

  ApiErrorType? get errorNotification => _errorNotification.value;

  set loadingNotification(bool value) => _loadingNotification.value = value;

  set loadingNotificationPagination(bool value) =>
      _loadingNotificationPagination.value = value;

  set notificationsSections(List<NotificationSectionEntity> value) =>
      _notificationsSections.value = value;

  set errorNotification(ApiErrorType? value) =>
      _errorNotification.value = value;

  Future<void> getNotifications({bool isPaginate = false}) async {
    if (loadingNotification) return;
    await executeApi(
      action: () async {
        if (isPaginate) {
          loadingNotificationPagination = true;
        } else {
          loadingNotification = true;
          page = 1;
          notificationsSections.clear();
        }
        errorNotification = null;
        final params = PaginationParams(page: page, size: 20);
        final data = await _notificationRepo.getNotifications(params: params);
        _mergeSections(groupNotifications(data.data));
        meta = data.meta;
        page++;
      },
      errorHandler: (error) => errorNotification = error.type,
      after: () {
        loadingNotification = false;
        loadingNotificationPagination = false;
      },
    );
  }

  void _mergeSections(List<NotificationSectionEntity> newSections) {
    for (final newSection in newSections) {
      final index = notificationsSections.indexWhere(
        (section) => section.date == newSection.date,
      );

      if (index != -1) {
        // ✅ Section exists → append items
        notificationsSections[index].data.addAll(newSection.data);

        // Optional: sort داخل نفس السيكشن
        notificationsSections[index].data.sort(
          (a, b) => DateTime.parse(
            b.createdAt,
          ).compareTo(DateTime.parse(a.createdAt)),
        );
      } else {
        // ❌ Section not found → add new
        notificationsSections.add(newSection);
      }
    }

    // ✅ Keep sections sorted
    notificationsSections.sort((a, b) => b.date.compareTo(a.date));
  }

  List<NotificationSectionEntity> groupNotifications(
    List<NotificationEntity> notifications,
  ) {
    final Map<DateTime, List<NotificationEntity>> grouped = {};

    for (final notification in notifications) {
      final dateTime = DateTime.parse(notification.createdAt).toLocal();
      final normalizedDate = normalizeDate(dateTime);

      if (!grouped.containsKey(normalizedDate)) {
        grouped[normalizedDate] = [];
      }

      grouped[normalizedDate]!.add(notification);
    }

    return grouped.entries.map((entry) {
      return NotificationSectionEntity(date: entry.key, data: entry.value);
    }).toList()..sort((a, b) => b.date.compareTo(a.date)); // newest first
  }

  DateTime normalizeDate(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  void onTapNotification(NotificationEntity item) {
    onTapNotificationPayload(type: item.payloadType, payload: item.payload);
    readNotification(item.id);
  }

  Future<void> readNotification(int id) async {
    await executeApi(
      action: () async {
        await _notificationRepo.readNotification(id: id);
        _markNotificationAsRead(id);
        _homeController.getNotificationCount();
      },
    );
  }

  void _markNotificationAsRead(int id) {
    for (int i = 0; i < notificationsSections.length; i++) {
      final section = notificationsSections[i];

      final index = section.data.indexWhere((n) => n.id == id);

      if (index != -1) {
        final updatedNotification = section.data[index].copyWith(read: true);

        section.data[index] = updatedNotification;

        _notificationsSections.refresh();

        return;
      }
    }
  }

  Future<void> markAllRead() async {
    final data = notificationsSections
        .map((e) => e.data.where((e) => !e.read).toList())
        .toList();
    for (var element in data) {
      for (var notification in element) {
        await readNotification(notification.id);
      }
    }
  }

  @override
  void onInit() {
    scrollController.addListener(() async {
      if (scrollController.offset >=
          scrollController.position.maxScrollExtent - 100) {
        if (page <= meta.totalPages && !loadingNotificationPagination) {
          await getNotifications(isPaginate: true);
        }
      }
    });
    getNotifications();
    super.onInit();
  }

  @override
  void onClose() {
    scrollController.dispose();
    _loadingNotification.close();
    _loadingNotificationPagination.close();
    _notificationsSections.close();
    _errorNotification.close();
    super.onClose();
  }
}
