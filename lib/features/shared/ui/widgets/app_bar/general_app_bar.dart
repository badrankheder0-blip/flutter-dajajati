import 'package:dajajati/features/shared/ui/widgets/buttons/app_back_button.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GeneralAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final void Function()? onTapBack;
  final List<Widget>? actions;

  const GeneralAppBar({
    super.key,
    required this.title,
    this.onTapBack,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: .ltr,
      child: AppBar(
        title: Text(
          title,
          style: Get.textTheme.labelSmall?.copyWith(
            fontWeight: .w700,
            fontSize: FontSize.s22,
          ),
        ),
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: AppBackButton(onTap: onTapBack),
        leadingWidth: 42 + 24,
        actionsPadding: const EdgeInsetsDirectional.only(end: 24),
        actions: actions,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
