// import 'package:cupertino_listview/cupertino_listview.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/notifications/controllers/notification_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';

import 'empty_notification_widget.dart';
import 'notification_item.dart';
import 'notification_section_item.dart';

class NotificationsList extends GetView<NotificationController> {
  const NotificationsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => RefreshIndicator(
        onRefresh: controller.getNotifications,
        child: CustomScrollView(
          controller: controller.scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            if (controller.loadingNotification)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(child: LoopingVideo(path: UiAssets.loading)),
              )
            else if (controller.errorNotification != null)
              SliverFillRemaining(
                hasScrollBody: false,
                child: ApiErrorWidget(type: controller.errorNotification!),
              )
            else if (controller.notificationsSections.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyNotificationWidget(),
              )
            else
              // SliverFillRemaining(
              //   child: CupertinoListView.builder(
              //     sectionCount: controller.notificationsSections.length,
              //     padding: const .symmetric(horizontal: 24, vertical: 16),
              //     sectionBuilder: (context, index, isFloating) {
              //       return Obx(
              //         () => NotificationSectionItem(
              //           title: Jiffy.parseFromDateTime(
              //             controller.notificationsSections[index.section].date,
              //           ).fromNow(),
              //         ),
              //       );
              //     },
              //     childBuilder: (context, index) {
              //       return Obx(() {
              //         if (index.child ==
              //             controller
              //                 .notificationsSections[index.section]
              //                 .data
              //                 .length) {
              //           return const Center(
              //             child: CupertinoActivityIndicator(),
              //           );
              //         }
              //         return NotificationItem(
              //           item: controller
              //               .notificationsSections[index.section]
              //               .data[index.child],
              //           onTapNotification: controller.onTapNotification,
              //         );
              //       });
              //     },
              //     separatorBuilder: (context, index) => 16.verticalSpace,
              //     itemInSectionCount: (section) =>
              //         controller.loadingNotificationPagination
              //         ? controller.notificationsSections[section].data.length +
              //               1
              //         : controller.notificationsSections[section].data.length,
              //   ),
              // ),
              SliverPadding(
                padding: const .symmetric(horizontal: 24, vertical: 16),
                sliver: SliverList.separated(
                  itemBuilder: (context, index) {
                    return Obx(
                      () => Column(
                        children: [
                          NotificationSectionItem(
                            title: Jiffy.parseFromDateTime(
                              controller
                                      .notificationsSections[index]
                                      .data
                                      .isEmpty
                                  ? controller.notificationsSections[index].date
                                  : DateTime.parse(
                                      controller
                                          .notificationsSections[index]
                                          .data
                                          .first
                                          .createdAt,
                                    ),
                            ).fromNow(),
                          ),
                          ...List.generate(
                            controller
                                    .notificationsSections[index]
                                    .data
                                    .length +
                                (controller.loadingNotificationPagination
                                    ? 1
                                    : 0),
                            (index1) {
                              if (index1 ==
                                  controller
                                      .notificationsSections[index]
                                      .data
                                      .length) {
                                return const Center(
                                  child: CupertinoActivityIndicator(),
                                );
                              }
                              return NotificationItem(
                                item: controller
                                    .notificationsSections[index]
                                    .data[index1],
                                onTapNotification: controller.onTapNotification,
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => 16.verticalSpace,
                  itemCount: controller.notificationsSections.length,
                ),
              ),
            20.verticalSpace.toSliver,
          ],
        ),
      ),
    );
  }
}
