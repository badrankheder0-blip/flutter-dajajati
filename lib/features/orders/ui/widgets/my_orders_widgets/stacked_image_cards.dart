import 'package:dajajati/features/shared/ui/widgets/images/app_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StackedImageCards extends StatelessWidget {
  const StackedImageCards({
    super.key,
    required this.images,
    this.width = 75,
    this.height = 75,
    this.offset = 15, // how much each card shifts to the left
    this.radius = 8,
    this.borderWidth = 2,
  });

  /// Provide at least 3 images (AssetImage/NetworkImage/etc.)
  final List<String> images;

  final double width;
  final double height;
  final double offset;
  final double radius;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    int extraCount = (images.length - 1).clamp(0, 2);
    return SizedBox(
      width: width + (offset * extraCount),
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: List.generate(images.length, (index) {
          return PositionedDirectional(
            start: offset * index,
            top: 0,
            child: Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(radius),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 4,
                    spreadRadius: 0,
                    offset: const Offset(0, 4),
                    color: Get.theme.shadowColor.withAlpha(16),
                  ),
                ],
                border: Border.all(
                  color: Get.theme.cardColor,
                  width: 2,
                  strokeAlign: BorderSide.strokeAlignInside,
                ),
              ),
              child: AppImage(
                image: images[index],
                width: width,
                height: height,
                radius: radius,
                fit: .cover,
              ),
            ),
          );
        }),
      ),
    );
  }
}
