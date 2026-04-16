import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/main/controllers/main_controller.dart';
import 'package:dajajati/features/search/ui/widgets/not_in_search_widget.dart';
import 'package:dajajati/features/search/ui/widgets/search_products_list.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/search/controllers/search_controller.dart';
import 'package:dajajati/features/search/ui/widgets/most_search_list.dart';
import 'package:dajajati/features/search/ui/widgets/recent_search_list.dart';
import 'package:dajajati/features/search/ui/widgets/search_category_list.dart';
import 'package:dajajati/features/search/ui/widgets/search_filed.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchPage extends GetView<ProductSearchController> {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(
        title: AppStrings.search.tr,
        onTapBack: () => Get.find<MainController>().setIndex(0),
      ),
      body: Column(
        children: [
          const SearchFiled(),
          29.verticalSpace,
          const SearchCategoryList(),
          Expanded(
            child: RefreshIndicator(
              onRefresh: controller.refreshSearchPage,
              child: Obx(
                () => CustomScrollView(
                  controller: controller.scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    if (controller.errorSearch != null)
                      SliverFillRemaining(
                        fillOverscroll: false,
                        hasScrollBody: false,
                        child: ApiErrorWidget(type: controller.errorSearch!),
                      )
                    else ...[
                      if (controller.products.isNotEmpty ||
                          controller.loadingSearch) ...[
                        const SearchProductsList(),
                      ] else ...[
                        if (!controller.isAfterSearch) ...[
                          20.verticalSpace.toSliver,
                          if (controller.mySearchList.isNotEmpty ||
                              controller.loadingMySearchList) ...[
                            SliverPadding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              sliver: Row(
                                spacing: 8,
                                children: [
                                  Expanded(
                                    child: Text(
                                      AppStrings.yourRecentSearchHistory.tr,
                                      style: Get.textTheme.labelSmall?.copyWith(
                                        fontSize: FontSize.s14,
                                        fontWeight: .w700,
                                      ),
                                    ),
                                  ),
                                  if (!controller.loadingMySearchList)
                                    InkWell(
                                      onTap: controller.clearSearchList,
                                      child: const AppIcon(
                                        icon: UiAssets.trash,
                                      ),
                                    ),
                                ],
                              ).toSliver,
                            ),
                            13.verticalSpace.toSliver,
                            const RecentSearchList(),
                            18.verticalSpace.toSliver,
                          ],
                          if (controller.mostSearchProducts.isNotEmpty ||
                              controller.loadingMostSearch) ...[
                            SliverPadding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              sliver: Text(
                                AppStrings.mostSearchedForInDajajati.tr,
                                style: Get.textTheme.labelSmall?.copyWith(
                                  fontSize: FontSize.s14,
                                  fontWeight: .w700,
                                ),
                              ).toSliver,
                            ),
                            13.verticalSpace.toSliver,
                            const MostSearchList(),
                          ],
                        ] else
                          const SliverFillRemaining(
                            hasScrollBody: false,
                            child: Center(
                              child: NotInSearchWidget(
                                title: AppStrings.currentlyUnavailable,
                                icon: UiAssets.dajajatiSadColored,
                              ),
                            ),
                          ),
                      ],
                      20.verticalSpace.toSliver,
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
