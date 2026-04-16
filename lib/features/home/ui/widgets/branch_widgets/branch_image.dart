import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/branch_controller.dart';
import 'package:dajajati/features/home/data/enum/branch_status.dart';
import 'package:dajajati/features/home/ui/widgets/branch_widgets/branch_card_info_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BranchImage extends GetView<BranchController> {
  const BranchImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: .center,
      clipBehavior: .none,
      children: [
        Stack(
          children: [
            AspectRatio(
              aspectRatio: 374 / 241,
              child: ColorFiltered(
                colorFilter:
                    controller.branch.status == BranchStatus.closed ||
                        controller.branch.status == BranchStatus.highPressure ||
                        controller.branch.status == BranchStatus.mediumPressure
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
                child: AppImage(
                  image: controller.branch.imageUrl,
                  width: 374,
                  height: 241,
                  fit: .cover,
                ),
              ),
            ),
          ],
        ),
        Positioned(
          width: 1.w(context) - 48,
          bottom: -30,
          child: const BranchCardInfoWidget(),
        ),
      ],
    );
  }
}
