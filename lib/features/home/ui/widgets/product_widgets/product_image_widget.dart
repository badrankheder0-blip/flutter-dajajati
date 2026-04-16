import 'package:cached_network_image/cached_network_image.dart';
import 'package:dajajati/features/home/controllers/product_controller.dart';
import 'package:dajajati/features/home/data/enum/product_status.dart';
import 'package:dajajati/features/shared/ui/widgets/buttons/app_back_button.dart';
import 'package:dajajati/features/shared/ui/widgets/buttons/favorite_button.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductImageWidget extends GetView<ProductController> {
  const ProductImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 393 / 300,
      child: Directionality(
        textDirection: .rtl,
        child: Stack(
          children: [
            Positioned.fill(
              child: Hero(
                tag: 'image',
                child: ClipRRect(
                  borderRadius: .circular(10),
                  child: ColorFiltered(
                    colorFilter:
                        controller.product.status != ProductStatus.active
                        ? const ColorFilter.matrix(<double>[
                            0.2126,
                            0.7152,
                            0.0722,
                            0,
                            0,
                            0.2126,
                            0.7152,
                            0.0722,
                            0,
                            0,
                            0.2126,
                            0.7152,
                            0.0722,
                            0,
                            0,
                            0,
                            0,
                            0,
                            1,
                            0,
                          ])
                        : const ColorFilter.mode(
                            Colors.transparent,
                            BlendMode.multiply,
                          ),
                    child: CachedNetworkImage(
                      imageUrl: controller.product.imageUrl,
                      fit: .cover,
                      errorWidget: (context, url, error) => Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.rectangle,
                        ),
                        child: const AppIcon(
                          icon: UiAssets.imagePlaceHolder,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const PositionedDirectional(
              top: 12,
              end: 0,
              child: Directionality(
                textDirection: .ltr,
                child: SafeArea(child: AppBackButton()),
              ),
            ),
            if (!controller.product.isOffer)
              PositionedDirectional(
                bottom: 24,
                start: 22,
                child: FavoriteButton(
                  inWishlist: controller.product.inWishlist,
                  size: 42,
                  iconSize: 30,
                  id: controller.product.id,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
