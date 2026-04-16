import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/home/controllers/best_seller_controller.dart';
import 'package:dajajati/features/home/ui/widgets/best_seller_widgets/best_seller_product_list.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BestSellerPage extends GetView<BestSellerController> {
  const BestSellerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.bestSeller.tr),
      body: const BestSellerProductList(),
    );
  }
}
