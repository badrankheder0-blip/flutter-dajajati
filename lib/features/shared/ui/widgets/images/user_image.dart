import 'package:dajajati/features/auth/data/enum/gender_type.dart';
import 'package:dajajati/features/auth/data/enum/user_type.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserImage extends StatelessWidget {
  final double? width;
  final double? height;
  final double? padding;
  final UserType userType;
  final GenderType genderType;

  const UserImage({
    super.key,
    this.width,
    this.height,
    this.padding,
    required this.userType,
    required this.genderType,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 160,
      height: height ?? 160,
      clipBehavior: .none,
      padding: .only(top: padding ?? 10),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.tertiaryContainer,
        shape: .circle,
      ),
      child: Stack(
        clipBehavior: .none,
        children: [
          Align(alignment: .center, child: Image.asset(getImageFromTypes())),
          if (userType == UserType.customerVIP)
            PositionedDirectional(
              start: -15,
              top: -5,
              child: Container(
                clipBehavior: .none,
                padding: const .symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Get.theme.colorScheme.primary,
                  borderRadius: .circular(10),
                ),
                child: Text(
                  'VIP',
                  style: Get.textTheme.titleSmall?.copyWith(
                    fontWeight: .w500,
                    fontSize: FontSize.s14,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String getImageFromTypes() {
    if (userType == UserType.customerVIP) {
      return UiAssets.userVIP;
    }
    switch (genderType) {
      case GenderType.male:
        return UiAssets.userMale;
      case GenderType.female:
        return UiAssets.userFemale;
    }
  }
}
