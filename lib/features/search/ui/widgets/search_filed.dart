import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/search/controllers/search_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchFiled extends GetView<ProductSearchController> {
  const SearchFiled({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Obx(
        () => TextFormField(
          controller: controller.searchController,
          onTapOutside: (event) => FocusScope.of(context).unfocus(),
          textInputAction: .search,
          decoration: InputDecoration(
            prefixIcon: const Padding(
              padding: .all(12),
              child: AppIcon(icon: UiAssets.search),
            ),
            suffixIcon: controller.isFiledNotEmpty
                ? InkWell(
                    onTap: controller.clearSearch,
                    splashColor: Colors.transparent,
                    child: Icon(
                      Icons.close,
                      color: Get.theme.colorScheme.onSurface,
                    ),
                  )
                : null,
            hintText: AppStrings.whatDoYouWantToSearchFor.tr,
          ),
          onFieldSubmitted: (value) => controller.getSearchProducts(),
        ),
      ),
    );
  }
}
