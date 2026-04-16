import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/main/controllers/main_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/profile/controllers/profile_controller.dart';
import 'package:dajajati/features/profile/ui/widgets/profile_widgets/settings_item.dart';
import 'package:dajajati/features/profile/ui/widgets/profile_widgets/user_card_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfilePage extends GetView<ProfileController> {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(
        title: AppStrings.profile.tr,
        onTapBack: () => Get.find<MainController>().setIndex(0),
      ),
      body: Obx(
        () => Padding(
          padding: const .only(bottom: 20, top: 55),
          child: RefreshIndicator(
            onRefresh: controller.refreshController,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                if (controller.loadingProfile)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(child: LoopingVideo(path: UiAssets.loading)),
                  )
                else if (controller.errorProfile != null)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: ApiErrorWidget(type: controller.errorProfile!),
                  )
                else ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: UserCardWidget(),
                  ).toSliver,
                  23.verticalSpace.toSliver,
                  SettingsItem(
                    title: AppStrings.myAddresses,
                    icon: UiAssets.point,
                    onTap: () => Get.toNamed(AppRoutes.myAddressRoute),
                  ).toSliver,
                  SettingsItem(
                    title: AppStrings.myFavorite,
                    icon: UiAssets.favorite,
                    onTap: () => Get.toNamed(AppRoutes.favoriteRoute),
                  ).toSliver,
                  SettingsItem(
                    title: AppStrings.myOrders,
                    icon: UiAssets.box,
                    onTap: () => Get.find<MainController>().setIndex(3),
                  ).toSliver,
                  SettingsItem(
                    title: AppStrings.myCodes,
                    icon: UiAssets.priceTag,
                    onTap: () => Get.toNamed(AppRoutes.myCodesRoute),
                  ).toSliver,
                  SettingsItem(
                    title: AppStrings.inviteFriends,
                    icon: UiAssets.userCirlceAdd,
                    onTap: () => Get.toNamed(AppRoutes.inviteFriendsRoute),
                  ).toSliver,
                  SettingsItem(
                    title: AppStrings.language,
                    icon: UiAssets.translate,
                    onTap: () => Get.toNamed(AppRoutes.languageRoute),
                  ).toSliver,
                  SettingsItem(
                    title: AppStrings.privacyPolicy,
                    icon: UiAssets.userOctagon,
                    onTap: () => Get.toNamed(AppRoutes.privacyPolicyRoute),
                  ).toSliver,
                  SettingsItem(
                    title: AppStrings.getHelp,
                    icon: UiAssets.lampOn,
                    onTap: () => Get.toNamed(AppRoutes.getHelpRoute),
                  ).toSliver,
                  SettingsItem(
                    title: AppStrings.aboutTheApp,
                    icon: UiAssets.dajajati,
                    onTap: () => Get.toNamed(AppRoutes.aboutAppRoute),
                  ).toSliver,
                  SettingsItem(
                    title: AppStrings.joinDajajatiTeam,
                    icon: UiAssets.people,
                    onTap: () => Get.toNamed(AppRoutes.joinDajajatiTeamRoute),
                  ).toSliver,
                  SettingsItem(
                    title: AppStrings.deleteMyAccount,
                    icon: UiAssets.trash,
                    iconColor: Get.theme.colorScheme.onSurface,
                    onTap: () => Get.toNamed(AppRoutes.deleteAccountRoute),
                  ).toSliver,
                  30.verticalSpace.toSliver,
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    sliver: ElevatedButton(
                      onPressed: controller.logout,
                      child: Row(
                        mainAxisAlignment: .center,
                        spacing: 12,
                        children: [
                          const AppIcon(icon: UiAssets.logout),
                          Text(
                            AppStrings.logout.tr,
                            style: Get.textTheme.labelSmall?.copyWith(
                              fontWeight: .w700,
                              fontSize: FontSize.s18,
                            ),
                          ),
                        ],
                      ),
                    ).toSliver,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
