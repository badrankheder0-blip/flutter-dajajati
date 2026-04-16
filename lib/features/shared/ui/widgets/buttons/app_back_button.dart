import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppBackButton extends StatelessWidget {
  final void Function()? onTap;
  const AppBackButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // splashColor: Colors.transparent,
      // highlightColor: Colors.transparent,
      onTap: onTap ?? () => Get.back(),
      child: Container(
        width: 42,
        height: 42,
        margin: const EdgeInsetsDirectional.only(start: 24),
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Get.theme.shadowColor.withAlpha(16),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
          shape: .circle,
        ),
        child: const Icon(Icons.arrow_back),
      ),
    );
  }
}
