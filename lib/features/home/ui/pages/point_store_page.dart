import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/home/controllers/point_store_controller.dart';
import 'package:dajajati/features/home/ui/widgets/point_store/my_points_widget.dart';
import 'package:dajajati/features/home/ui/widgets/point_store/points_divider.dart';
import 'package:dajajati/features/home/ui/widgets/point_store/points_gift_list.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PointStorePage extends GetView<PointStoreController> {
  const PointStorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.pointStore.tr),
      body: RefreshIndicator(
        onRefresh: controller.refreshStore,
        child: const CustomScrollView(
          slivers: [MyPointsWidget(), PointsDivider(), PointsGiftList()],
        ),
      ),
    );
  }
}
