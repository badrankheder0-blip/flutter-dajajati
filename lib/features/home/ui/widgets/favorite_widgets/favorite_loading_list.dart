import 'package:dajajati/features/shared/ui/widgets/product/product_loading.dart';
import 'package:flutter/material.dart';

class FavoriteLoadingList extends StatelessWidget {
  const FavoriteLoadingList({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const .symmetric(horizontal: 24, vertical: 43),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 160.5,
        mainAxisExtent: 207 + 12,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
        childAspectRatio: 160.5 / (207 + 12),
      ),
      itemBuilder: (context, index) => const ProductLoading(),
      itemCount: 6,
    );
  }
}
