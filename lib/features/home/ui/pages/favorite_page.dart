import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/home/controllers/favorite_controller.dart';
import 'package:dajajati/features/home/ui/widgets/favorite_widgets/empty_favorite_widget.dart';
import 'package:dajajati/features/home/ui/widgets/favorite_widgets/favorite_loading_list.dart';
import 'package:dajajati/features/home/ui/widgets/favorite_widgets/favorite_products_list.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoritePage extends GetView<FavoriteController> {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.myFavorite.tr),
      body: Obx(
        () => controller.loadingFavorite
            ? const FavoriteLoadingList()
            : controller.errorType != null
            ? ApiErrorWidget(type: controller.errorType!)
            : controller.products.isEmpty
            ? const EmptyFavoriteWidget()
            : const FavoriteProductsList(),
      ),
    );
  }
}
