import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/home_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/product/product_item.dart';
import 'package:dajajati/features/shared/ui/widgets/product/product_loading.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeBestSeller extends GetView<HomeController> {
  const HomeBestSeller({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: 12),
      child: Obx(
        () => Column(
          children: [
            if (controller.loadingMostSelles)
              Column(
                children: [
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        AppStrings.bestSeller.tr,
                        style: Get.textTheme.labelSmall?.copyWith(
                          fontSize: FontSize.s16,
                          fontWeight: .w700,
                        ),
                      ),
                      InkWell(
                        splashColor: Colors.transparent,
                        onTap: () => Get.toNamed(
                          AppRoutes.bestSellerRoute,
                          arguments: controller.mostSelles,
                        ),
                        child: Text(
                          AppStrings.showAll.tr,
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontSize: FontSize.s13,
                            fontWeight: .w500,
                            color: Get.theme.colorScheme.primaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                  26.verticalSpace,
                  SizedBox(
                    height: 207,
                    child: ListView.separated(
                      clipBehavior: .none,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) => const ProductLoading(),
                      separatorBuilder: (context, index) => 10.horizontalSpace,
                      itemCount: 10,
                    ),
                  ),
                ],
              )
            else if (controller.errorMostSelles.isNotEmpty)
              SizedBox(
                height: 207,
                child: Center(
                  child: Column(
                    spacing: 20,
                    mainAxisAlignment: .center,
                    children: [
                      Text(
                        controller.errorMostSelles,
                        style: Get.textTheme.titleSmall?.copyWith(
                          fontSize: FontSize.s14,
                          fontWeight: .w500,
                        ),
                      ),
                      IconButton(
                        onPressed: controller.getMostSellesProduct,
                        icon: Icon(
                          Icons.refresh,
                          color: Get.theme.colorScheme.onSurface,
                          size: 35,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else if (controller.mostSelles.isNotEmpty) ...[
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    AppStrings.bestSeller.tr,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontSize: FontSize.s16,
                      fontWeight: .w700,
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    onTap: () => Get.toNamed(
                      AppRoutes.bestSellerRoute,
                      arguments: controller.mostSelles,
                    ),
                    child: Text(
                      AppStrings.showAll.tr,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s13,
                        fontWeight: .w500,
                        color: Get.theme.colorScheme.primaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
              26.verticalSpace,
              SizedBox(
                height: 207,
                child: controller.loadingMostSelles
                    ? ListView.separated(
                        clipBehavior: .none,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) => const ProductLoading(),
                        separatorBuilder: (context, index) =>
                            10.horizontalSpace,
                        itemCount: 10,
                      )
                    : controller.errorMostSelles.isNotEmpty
                    ? Center(
                        child: Column(
                          spacing: 20,
                          mainAxisAlignment: .center,
                          children: [
                            Text(
                              controller.errorMostSelles,
                              style: Get.textTheme.titleSmall?.copyWith(
                                fontSize: FontSize.s14,
                                fontWeight: .w500,
                              ),
                            ),
                            IconButton(
                              onPressed: controller.getMostSellesProduct,
                              icon: Icon(
                                Icons.refresh,
                                color: Get.theme.colorScheme.onSurface,
                                size: 35,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.separated(
                        clipBehavior: .none,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) =>
                            ProductItem(item: controller.mostSelles[index]),
                        separatorBuilder: (context, index) =>
                            10.horizontalSpace,
                        itemCount: controller.mostSelles.length,
                      ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
