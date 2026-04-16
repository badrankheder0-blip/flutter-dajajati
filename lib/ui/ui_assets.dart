/// A centralized utility class for managing static asset paths used in the UI.
///
/// This helps avoid hardcoding asset paths throughout the app
/// and provides a single source of truth for all asset references.
///
const String _iconPath = 'assets/icons';
const String _imagesPath = 'assets/images';
const String _animationPath = 'assets/animation';
const String _errorsPath = 'assets/errors';
const String _categoriesPath = 'assets/categories';

class UiAssets {
  // Private constructor to prevent instantiation.
  UiAssets._();

  /// ─────────────────────────────────────
  /// Icons
  /// ─────────────────────────────────────

  static const String search = '$_iconPath/search.svg';
  static const String clock = '$_iconPath/clock.svg';
  static const String userPlaceHolder = '$_iconPath/user_place_holder.svg';
  static const String calendar = '$_iconPath/calendar.svg';
  static const String point = '$_iconPath/point.svg';
  static const String emptyAddress = '$_iconPath/empty_locations.svg';
  static const String homeFill = '$_iconPath/home_fill.svg';
  static const String home = '$_iconPath/home.svg';
  static const String orders = '$_iconPath/orders.svg';
  static const String profile = '$_iconPath/profile.svg';
  static const String favorite = '$_iconPath/favorite.svg';
  static const String cart = '$_iconPath/cart.svg';
  static const String notification = '$_iconPath/notification.svg';
  static const String chickenLogo = '$_iconPath/chicken_logo.svg';
  static const String mostSearch = '$_iconPath/most_search.svg';
  static const String dajajatiSadColored =
      '$_iconPath/dajajati_sad_colored.svg';
  static const String dajajatiSad = '$_iconPath/dajajati_sad.svg';
  static const String moreHoriz = '$_iconPath/more_horiz.svg';
  static const String user = '$_iconPath/user.svg';
  static const String phone = '$_iconPath/phone.svg';
  static const String pen = '$_iconPath/pen.svg';
  static const String box = '$_iconPath/box.svg';
  static const String people = '$_iconPath/people.svg';
  static const String translate = '$_iconPath/translate.svg';
  static const String dajajati = '$_iconPath/dajajati.svg';
  static const String lampOn = '$_iconPath/lamp_on.svg';
  static const String userOctagon = '$_iconPath/user_octagon.svg';
  static const String userCirlceAdd = '$_iconPath/user_cirlce_add.svg';
  static const String priceTag = '$_iconPath/price_tag.svg';
  static const String logout = '$_iconPath/logout.svg';
  static const String dajajatiArabic = '$_iconPath/dajajati_arabic.svg';
  static const String sendButton = '$_iconPath/send_button.svg';
  static const String checked = '$_iconPath/checked.svg';
  static const String pointGift = '$_iconPath/point_gift.svg';
  static const String taskSquare = '$_iconPath/task_square.svg';
  static const String whatsapp = '$_iconPath/whatsapp.svg';
  static const String scooter = '$_iconPath/scooter.svg';
  static const String shop = '$_iconPath/shop.svg';
  static const String boxCheck = '$_iconPath/box_check.svg';
  static const String checkCircle = '$_iconPath/check_circle.svg';
  static const String mapPoint = '$_iconPath/map_point.svg';
  static const String foodDelivery = '$_iconPath/food_delivery.png';
  static const String foodDelivery2 = '$_iconPath/food_delivery_2.png';
  static const String userMale = '$_iconPath/user_male.png';
  static const String userFemale = '$_iconPath/user_female.png';
  static const String userVIP = '$_iconPath/user_vip.png';
  static const String ratingLike = '$_iconPath/rating_like.svg';
  static const String ratingLikeColored = '$_iconPath/rating_like_colored.svg';
  static const String navigation = '$_iconPath/navigation.svg';
  static const String copy = '$_iconPath/copy.svg';
  static const String emptyFavorite = '$_iconPath/empty_favorite.svg';
  static const String ticketSale = '$_iconPath/ticket_sale.svg';
  static const String emptyNotification = '$_iconPath/empty_notification.svg';
  static const String emptyOrders = '$_iconPath/empty_orders.svg';
  static const String dajajatiRate = '$_iconPath/dajajati_rate.svg';
  static const String star = '$_iconPath/star.svg';
  static const String starColored = '$_iconPath/star_colored.svg';
  static const String dajajatiCancelOrder =
      '$_iconPath/dajajati_cancel_order.svg';
  static const String phoneOutline = '$_iconPath/phone_outline.svg';
  static const String trash = '$_iconPath/trash.svg';
  static const String share = '$_iconPath/share.svg';
  static const String wallet = '$_iconPath/wallet.svg';
  static const String discountIcon = '$_iconPath/discount_icon.gif';
  static const String calendar2 = '$_iconPath/calendar_2.svg';
  static const String error = '$_iconPath/error.svg';
  static const String imagePlaceHolder = '$_iconPath/image_place_holder.svg';
  static const String edit = '$_iconPath/edit.svg';
  static const String messages = '$_iconPath/messages.svg';
  static const String more = '$_iconPath/more.svg';
  static const String offers = '$_iconPath/offers.svg';
  static const String deleteAccount = '$_iconPath/delete_account.svg';
  static const String headset = '$_iconPath/headset.svg';
  static const String facebook = '$_iconPath/facebook.svg';
  static const String lang = '$_iconPath/lang.svg';

  /// ─────────────────────────────────────
  /// Images
  /// ─────────────────────────────────────

  static const String logo = '$_imagesPath/logo.svg';
  static const String welcome = '$_imagesPath/welcome.webp';
  static const String dajajatech = '$_imagesPath/dajajatech.png';
  static const String isoImage = '$_imagesPath/iso_image.png';
  static const String inviteFrindsGift = '$_imagesPath/invite_frinds_gift.gif';
  static const String checkoutMap = '$_imagesPath/checkout_map.png';
  static const String success = '$_imagesPath/success.png';

  static String onBoarding(int index) =>
      '$_imagesPath/on_boarding_$index.${index == 3 ? 'png' : 'svg'}';

  /// ─────────────────────────────────────
  /// Animations
  /// ─────────────────────────────────────

  static const String cartEmpty = '$_animationPath/cart_empty.mp4';
  static const String loading = '$_animationPath/loading.mp4';
  static const String ratingAnimation = '$_animationPath/rating_animation.mp4';
  static const String sentOrder = '$_animationPath/sent_order.mp4';
  static const String confetti = '$_animationPath/confetti.json';
  static const String splashAnimation = '$_animationPath/splash_animation.gif';

  // Add Lottie or Rive animation paths here.
  // e.g., static const loadingAnimation = 'assets/animations/loading.json';

  /// ─────────────────────────────────────
  /// Errors
  /// ─────────────────────────────────────
  static const String noInternet = '$_errorsPath/no_internet.png';
  static const String notFound = '$_errorsPath/not_found.png';
  static const String serverError = '$_errorsPath/server_error.png';
  static const String unknownError = '$_errorsPath/unknown_error.png';

  /// ─────────────────────────────────────
  /// Categories
  /// ─────────────────────────────────────
  static String cat(int id) => '$_categoriesPath/cat_$id.png';
}
