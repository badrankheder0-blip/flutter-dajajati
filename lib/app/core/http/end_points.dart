class EndPoints {
  static const baseUrl = 'http://18.225.50.229:3000/';

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String sendOtp = '/auth/send-otp';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String authMe = '/auth/me';

  // Home
  static const String topSales = '/mobile/best-sellers';
  static const String categries = '/mobile/categories';
  static const String branches = '/mobile/branches';
  static const String favorite = '/mobile/wishlist';
  static const String removeFromFavorite = '/mobile/wishlist/{productId}';
  static const String productByCategory =
      '/mobile/products/category/{categoryId}';
  static const String sliderByCategory = '/mobile/slider-items';
  static const String productByID = '/mobile/products/{id}';
  static const String homeSlider = '/mobile/slider-items';
  static const String branchDetails = '/mobile/branches/{id}';
  static const String pointProgress = '/mobile/points/progress';
  static const String pointStores = '/mobile/rewards/user/status';
  static const String redeemCode = '/mobile/rewards/redeem';

  // Address
  static const String usersAddresses = '/mobile/users/addresses';
  static const String deleteAddress = '/mobile/users/addresses/{id}';

  // Profile
  static const String profile = '/mobile/users/profile';
  static const String faqs = '/mobile/faqs';
  static const String balance = '/mobile/points/balance';
  static const String myCodes = '/mobile/rewards/my-redemptions';
  static const String support = '/mobile/get-help';
  static const String joinUs = '/mobile/join-us';
  static const String terms = '/mobile/terms-and-conditions';
  static const String vipOffer = '/mobile/customer-vip-offers/current';
  static const String getReferral = '/mobile/users/referral';
  static const String deleteAccount = '/mobile/users/account';

  // Ai
  static const String aiChat = '/chat';
  static const String conversations = '/conversations';
  static const String deleteConversations = '/conversations/{id}';
  static const String conversationMessage =
      '/conversations/{conversationId}/messages';
  static const String rateAi = '/ai/rating';

  // Search
  static const String search = '/mobile/products/search';
  static const String mostSearch = '/mobile/products/most-searched';

  // Notification
  static const String notification = '/mobile/notifications';
  static const String readNotification = '/mobile/notifications/{id}/read';
  static const String updateFcmToken = '/mobile/users/fcm-token/register';
  static const String notificationCount = '/mobile/notifications/count';

  // Cart
  static const String cart = '/cart';
  static const String updateItemInCart = '/cart/items/{id}';
  static const String addItemToCart = '/cart/items';
  static const String deliveryCost = '/deliveries/estimate';
  static const String createOrder = '/mobile/orders';
  static const String upsellProducts = '/checkout-upsell';
  static const String validateCard = '/mobile/orders/validate-cart';
  static const String checkCoupon = '/mobile/rewards/code/{code}';

  // Orders
  static const String orders = '/mobile/orders';
  static const String orderByID = '/mobile/orders/{id}';
  static const String reorder = '/mobile/orders/reorder/{orderId}';
  static const String rateOrder = '/mobile/ratings';
  static const String cancelReasons = '/mobile/orders/cancel-reasons';
  static const String checkOrder = '/mobile/orders/reorder/{orderId}/check';
  static const String deliveryLocation =
      '/mobile/orders/{id}/delivery-location';

  // Shared
  static const String splashs = '/mobile/splash-screens';
  static const String appIcon = '/mobile/app-icons';
  static const String popup = '/mobile/popups/active';
  static const String downloadSplash = '/mobile/splash-screens/download';

  // Offers
  static const String offersByType = '/mobile/offers/type/{type}';
  static const String getOfferByID = '/mobile/offers/{id}';
}
