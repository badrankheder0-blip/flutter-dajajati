import 'package:dajajati/features/address/bindings/add_address_binding.dart';
import 'package:dajajati/features/address/bindings/my_address_binding.dart';
import 'package:dajajati/features/address/ui/pages/add_address_page.dart';
import 'package:dajajati/features/address/ui/pages/my_address_page.dart';
import 'package:dajajati/features/auth/bindings/create_account_binding.dart';
import 'package:dajajati/features/auth/bindings/login_binding.dart';
import 'package:dajajati/features/auth/bindings/otp_binding.dart';
import 'package:dajajati/features/auth/ui/pages/create_account_page.dart';
import 'package:dajajati/features/auth/ui/pages/invite_friend_code_page.dart';
import 'package:dajajati/features/auth/ui/pages/login_page.dart';
import 'package:dajajati/features/auth/ui/pages/otp_page.dart';
import 'package:dajajati/features/cart/bindings/cart_binding.dart';
import 'package:dajajati/features/cart/bindings/checkout_binding.dart';
import 'package:dajajati/features/cart/ui/pages/cart_page.dart';
import 'package:dajajati/features/cart/ui/pages/checkout_page.dart';
import 'package:dajajati/features/cart/ui/pages/success_order_page.dart';
import 'package:dajajati/features/home/bindings/best_seller_binding.dart';
import 'package:dajajati/features/home/bindings/branch_binding.dart';
import 'package:dajajati/features/home/bindings/category_details_binding.dart';
import 'package:dajajati/features/home/bindings/dajajatech_binding.dart';
import 'package:dajajati/features/home/bindings/favorite_binding.dart';
import 'package:dajajati/features/home/bindings/point_store_binding.dart';
import 'package:dajajati/features/home/bindings/product_binding.dart';
import 'package:dajajati/features/home/ui/pages/best_seller_page.dart';
import 'package:dajajati/features/home/ui/pages/branch_page.dart';
import 'package:dajajati/features/home/ui/pages/category_details_page.dart';
import 'package:dajajati/features/home/ui/pages/dajajatech_page.dart';
import 'package:dajajati/features/home/ui/pages/favorite_page.dart';
import 'package:dajajati/features/home/ui/pages/food_safety_page.dart';
import 'package:dajajati/features/home/ui/pages/point_store_page.dart';
import 'package:dajajati/features/home/ui/pages/product_page.dart';
import 'package:dajajati/features/live_activity_page.dart';
import 'package:dajajati/features/main/bindings/main_binding.dart';
import 'package:dajajati/features/main/ui/pages/main_page.dart';
import 'package:dajajati/features/notifications/bindings/notification_binding.dart';
import 'package:dajajati/features/notifications/ui/pages/notification_page.dart';
import 'package:dajajati/features/orders/bindings/branch_location_binding.dart';
import 'package:dajajati/features/orders/bindings/cancel_order_binding.dart';
import 'package:dajajati/features/orders/bindings/order_details_binding.dart';
import 'package:dajajati/features/orders/bindings/rate_order_binding.dart';
import 'package:dajajati/features/orders/bindings/track_order_binding.dart';
import 'package:dajajati/features/orders/ui/pages/cancel_order_page.dart';
import 'package:dajajati/features/orders/ui/pages/order_details_page.dart';
import 'package:dajajati/features/orders/ui/pages/rate_order_page.dart';
import 'package:dajajati/features/orders/ui/pages/show_branch_location_page.dart';
import 'package:dajajati/features/orders/ui/pages/track_order_page.dart';
import 'package:dajajati/features/profile/bindings/delete_account_binding.dart';
import 'package:dajajati/features/profile/bindings/get_help_binding.dart';
import 'package:dajajati/features/profile/bindings/invite_friends_binding.dart';
import 'package:dajajati/features/profile/bindings/join_dajajati_team_binding.dart';
import 'package:dajajati/features/profile/bindings/my_codes_binding.dart';
import 'package:dajajati/features/profile/bindings/profile_language_binding.dart';
import 'package:dajajati/features/profile/ui/pages/about_app_page.dart';
import 'package:dajajati/features/profile/ui/pages/delete_account_page.dart';
import 'package:dajajati/features/profile/ui/pages/get_help_page.dart';
import 'package:dajajati/features/profile/ui/pages/invite_friends_page.dart';
import 'package:dajajati/features/profile/ui/pages/join_dajajati_team_page.dart';
import 'package:dajajati/features/profile/ui/pages/language_page.dart';
import 'package:dajajati/features/profile/ui/pages/my_codes_page.dart';
import 'package:dajajati/features/profile/ui/pages/privacy_policy_page.dart';
import 'package:dajajati/features/shared/bindings/on_boarding_binding.dart';
import 'package:dajajati/features/shared/ui/pages/on_boarding_page.dart';
import 'package:dajajati/features/shared/ui/pages/splash_page.dart';
import 'package:dajajati/features/shared/ui/pages/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppRoutes {
  static final navigatorKey = GlobalKey<NavigatorState>();

  static const String splashRoute = '/';
  static const String welcomeRoute = '/welcome';
  static const String onBoardingRoute = '/on-boarding';
  static const String loginRoute = '/login';
  static const String createAccountRoute = '/create-account';
  static const String otpRoute = '/otp';
  static const String myAddressRoute = '/my-address';
  static const String addAddressRoute = '/add-address';
  static const String mainRoute = '/main';
  static const String dajajatechRoute = '/dajajatech';
  static const String foodSafetyRoute = '/food-safety';
  static const String productRoute = '/product';
  static const String categoryDetailsRoute = '/category-details';
  static const String branchRoute = '/branch';
  static const String pointStoreRoute = '/point-store';
  static const String favoriteRoute = '/favorite';
  static const String notificationRoute = '/notification';
  static const String orderDetailsRoute = '/order-details';
  static const String rateOrderRoute = '/rate-order';
  static const String cancelOrderRoute = '/cancel-order';
  static const String trackOrderRoute = '/track-order';
  static const String languageRoute = '/language';
  static const String inviteFriendsRoute = '/invite-friends';
  static const String myCodesRoute = '/my-codes';
  static const String getHelpRoute = '/get-help';
  static const String joinDajajatiTeamRoute = '/join-dajajati-team';
  static const String aboutAppRoute = '/about-app';
  static const String cartRoute = '/cart';
  static const String checkoutRoute = '/checkout';
  static const String successOrderRoute = '/success-order';
  static const String bestSellerRoute = '/best-seller';
  static const String privacyPolicyRoute = '/privacy-policy';
  static const String inviteFriendCodeRoute = '/invite-friend-code';
  static const String branchLocationRoute = '/branch-location';
  static const String deleteAccountRoute = '/delete-account';
  static const String testLiveActivityRoute = '/test-live-activity';

  static List<GetPage> pages = [
    GetPage(name: splashRoute, page: () => const SplashPage()),
    GetPage(name: welcomeRoute, page: () => const WelcomePage()),
    GetPage(
      name: onBoardingRoute,
      page: () => const OnBoardingPage(),
      binding: OnBoardingBinding(),
    ),
    GetPage(
      name: loginRoute,
      page: () => const LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: createAccountRoute,
      page: () => const CreateAccountPage(),
      binding: CreateAccountBinding(),
    ),
    GetPage(name: otpRoute, page: () => const OtpPage(), binding: OtpBinding()),
    GetPage(
      name: myAddressRoute,
      page: () => const MyAddressPage(),
      binding: MyAddressBinding(),
    ),
    GetPage(
      name: addAddressRoute,
      page: () => const AddAddressPage(),
      binding: AddAddressBinding(),
    ),
    GetPage(
      name: mainRoute,
      page: () => const MainPage(),
      binding: MainBinding(),
    ),
    GetPage(
      name: dajajatechRoute,
      page: () => const DajajatechPage(),
      binding: DajajatechBinding(),
    ),
    GetPage(name: foodSafetyRoute, page: () => const FoodSafetyPage()),
    GetPage(
      name: productRoute,
      page: () => const ProductPage(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: categoryDetailsRoute,
      page: () => const CategoryDetailsPage(),
      binding: CategoryDetailsBinding(),
    ),
    GetPage(
      name: branchRoute,
      page: () => const BranchPage(),
      binding: BranchBinding(),
    ),
    GetPage(
      name: pointStoreRoute,
      page: () => const PointStorePage(),
      binding: PointStoreBinding(),
    ),
    GetPage(
      name: favoriteRoute,
      page: () => const FavoritePage(),
      binding: FavoriteBinding(),
    ),
    GetPage(
      name: notificationRoute,
      page: () => const NotificationPage(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: orderDetailsRoute,
      page: () => const OrderDetailsPage(),
      binding: OrderDetailsBinding(),
    ),
    GetPage(
      name: rateOrderRoute,
      page: () => const RateOrderPage(),
      binding: RateOrderBinding(),
    ),
    GetPage(
      name: cancelOrderRoute,
      page: () => const CancelOrderPage(),
      binding: CancelOrderBinding(),
    ),
    GetPage(
      name: trackOrderRoute,
      page: () => const TrackOrderPage(),
      binding: TrackOrderBinding(),
    ),
    GetPage(
      name: languageRoute,
      page: () => const LanguagePage(),
      binding: ProfileLanguageBinding(),
    ),
    GetPage(
      name: inviteFriendsRoute,
      page: () => const InviteFriendsPage(),
      binding: InviteFriendsBinding(),
    ),
    GetPage(
      name: myCodesRoute,
      page: () => const MyCodesPage(),
      binding: MyCodesBinding(),
    ),
    GetPage(
      name: getHelpRoute,
      page: () => const GetHelpPage(),
      binding: GetHelpBinding(),
    ),
    GetPage(
      name: joinDajajatiTeamRoute,
      page: () => const JoinDajajatiTeamPage(),
      binding: JoinDajajatiTeamBinding(),
    ),
    GetPage(name: aboutAppRoute, page: () => const AboutAppPage()),
    GetPage(
      name: cartRoute,
      page: () => const CartPage(),
      binding: CartBinding(),
    ),
    GetPage(
      name: checkoutRoute,
      page: () => const CheckoutPage(),
      binding: CheckoutBinding(),
    ),
    GetPage(name: successOrderRoute, page: () => const SuccessOrderPage()),
    GetPage(
      name: bestSellerRoute,
      page: () => const BestSellerPage(),
      binding: BestSellerBinding(),
    ),
    GetPage(name: privacyPolicyRoute, page: () => const PrivacyPolicyPage()),
    GetPage(
      name: inviteFriendCodeRoute,
      page: () => const InviteFriendCodePage(),
    ),
    GetPage(
      name: branchLocationRoute,
      page: () => const ShowBranchLocationPage(),
      binding: BranchLocationBinding(),
    ),
    GetPage(
      name: deleteAccountRoute,
      page: () => const DeleteAccountPage(),
      binding: DeleteAccountBinding(),
    ),
    GetPage(
      name: testLiveActivityRoute,
      page: () => LiveActivityPage(),
    ),
  ];
}
