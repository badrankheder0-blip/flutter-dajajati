// do not forget to add .tr when use any key from this class
class AppStrings {
  // Errors
  static const String error = 'general.errors';
  static const String errorsUnknown = 'errors.unknown';
  static const String errorsUnknownDesc = 'errors.unknown_desc';
  static const String errorsConnection = 'errors.connection';
  static const String errorsConnectionDesc = 'errors.connection_desc';
  static const String errorsServer = 'errors.server';
  static const String errorsServerDesc = 'errors.server_desc';
  static const String errorsNotFound = 'errors.not_found';
  static const String errorsNotFoundDesc = 'errors.not_found_desc';
  static const String pleaseEnableLocationService =
      'please_enable_location_service';
  static const String pleaseEnableLocationPermission =
      'please_enable_location_permission';
  static const String errorSelectedTime = 'error_selected_time';

  // Validator
  static const String vRequired = 'v.required';
  static const String vPhone = 'v.phone';
  static const String vEmail = 'v.email';
  static const String vNumeric = 'v.numeric';
  static const String vLatitude = 'v.latitude';
  static const String vLongitude = 'v.longitude';

  // SP
  static const String sp = 'sp';

  // General
  static const String generalRetry = 'general.retry';
  static const String generalCancel = 'general.cancel';
  static const String generalExit = 'general.exit';
  static const String generalSkip = 'general.skip';
  static const String generalNext = 'general.next';
  static const String generalBack = 'general.back';
  static const String generalSend = 'general.send';
  static const String generalSave = 'general.save';
  static const String generalAnd = 'general.and';
  static const String generalPrivacyPolicy = 'general.privacy_policy';
  static const String generalTermsOfUse = 'general.terms_of_use';
  static const String generalAdd = 'general.add';
  static const String generalUpdate = 'general.update';
  static const String generalDelete = 'general.delete';
  static const String generalSuccess = 'general.success';
  static const String generalDeleteMessage = 'general.generalDeleteMessage';
  static const String generalShowMore = 'general.show_more';
  static const String generalNoDataFound = 'general.no_data_found';
  static const String generalEdit = 'general.edit';
  static const String generalSuccessMessage = 'general.success_message';
  static const String generalTryAgain = 'general.try_again';
  static const String generalNoDataToDisplay = 'general.no_data_to_display';
  static const String skipForNow = 'skip_for_now';
  static const String appName = 'app_name';
  static const String confirm = 'confirm';

  // Welcome
  static const String welcome = 'welcome';

  // On Boarding
  static const String followUp = 'follow_up';

  static String onBoardingTitle(int index) => 'on_boarding_title_$index';

  static String onBoardingDescription(int index) =>
      'on_boarding_description_$index';

  // Auth
  static const String login = 'login';
  static const String createAccount = 'create_account';
  static const String selectCountry = 'select_country';
  static const String dontHaveAnAccountRegisterNow =
      'dont_have_an_account_register_now';
  static const String searchByCountryOrPostalCode =
      'search_by_country_or_postal_code';
  static const String areYouSureAboutThePhoneNumber =
      'are_you_sure_about_the_phone_number';
  static const String accountVerification = 'account_verification';
  static const String theCodeWasSentTo = 'the_code_was_sent_to';
  static const String didntReceiveTheCode = 'didnt_receive_the_code';
  static const String resendTheCodeViaSMSTextMessage =
      'resend_the_code_via_sms_text_message';
  static const String resendTheCodeViaWhatsAppMessage =
      'resend_the_cod_via_whats_app_message';
  static const String verification = 'verification';
  static const String backTo = 'back_to';
  static const String emailOptional = 'email_optional';
  static const String nameRequired = 'name_required';
  static const String dateRequired = 'date_required';
  static const String addressRequired = 'location_required';
  static const String genderRequired = 'gender_required';
  static const String male = 'male';
  static const String female = 'female';
  static const String aNewVerificationCodeHasBeenSent =
      'a_new_verification_code_has_been_sent';
  static const String enterYourFriendsCode = 'enter_your_friends_code';
  static const String yourFriendsCode = 'your_friends_code';
  static const String confirmCode = 'confirm_code';
  static const String iDontHaveAnInvitationCodeFromAFriend =
      'i_dont_have_an_invitation_code_from_a_friend';

  /// Address
  static const String myAddress = 'my_address';
  static const String addAddress = 'add_address';
  static const String addAddressDescription = 'add_address_description';
  static const String addNewAddress = 'add_new_address';
  static const String location = 'location';
  static const String addressName = 'address_name';
  static const String area = 'area';
  static const String streetName = 'street_name';
  static const String buildingNumber = 'building_number';
  static const String detailedAddress = 'detailed_address';
  static const String locationRequired = 'locationRequired';

  /// Main
  static const String home = 'home_widgets';
  static const String search = 'search';
  static const String myOrders = 'orders';
  static const String yourAccount = 'your_account';
  static const String offers = 'offers';

  /// Home
  static const String orderStatus = 'order_status';
  static const String delivery = 'delivery';
  static const String dajajatiPointsStore = 'dajajati_points_store';
  static const String point = 'point';
  static const String dajajatech = 'dajajatech';
  static const String dajajatechDescription = 'dajajatech_description';
  static const String startTheConversation = 'start_the_conversation';
  static const String bestSeller = 'best_seller';
  static const String showAll = 'show_all';
  static const String showDetails = 'show_details';
  static const String whatWouldYouLikeToOrder = 'what_would_you_like_to_order';
  static const String isoTitle = 'iso_title';
  static const String isoDescription = 'iso_description';
  static const String dajajatiAi = 'dajajati_ai';
  static const String dajajatiSmartChat = 'dajajati_smart_chat';
  static const String suggestionDescription = 'suggestion_description';
  static const String aiFiledHint = 'ai_filed_hint';
  static const String foodSafety = 'food_safety';
  static const String foodSafetyDescription = 'food_safety_description';
  static const String chooseTheExtraAddOns = 'choose_the_extra_add_ons';
  static const String pleaseLetUsKnowIfYouHaveAnyAdditionalComments =
      'please_let_us_know_if_you_have_any_additional_comments';
  static const String addToCart = 'add_to_cart';
  static const String orderDetails = 'order_details';
  static const String contactCustomerService = 'contact_customer_service';
  static const String dajajatiChainBranches = 'dajajati_chain_branches';
  static const String selectTheOrderProcess = 'select_the_order_process';
  static const String deliveryOfTheOrderToTheSpecifiedLocation =
      'delivery_of_the_order_to_the_specified_location';
  static const String iWillPickUpTheOrderMyselfFromTheSpecifiedBranch =
      'i_will_pick_up_the_order_myself_from_the_specified_branch';
  static const String confirmReceiveOrderDescription =
      'confirm_receive_order_description';
  static const String rateYourExperienceWithDajajatiSmartChat =
      'rate_your_experience_with_dajajati_smart_chat';
  static const String rate = 'rate';
  static const String pointStore = 'point_store';
  static const String replacePoints = 'replace_points';
  static const String replacePointsForCode = 'replace_points_for_code';
  static const String favoriteEmpty = 'favorite_empty';
  static const String availableInAllBranches = 'available_in_all_branches';
  static const String pleaseSelectAllRequiredOptions =
      'please_select_all_required_options';
  static const String addedToCartSuccessfully = 'added_to_cart_successfully';
  static const String previousConversations = 'previous_conversations';
  static const String chatArchive = 'chat_archive';
  static const String startANewConversation = 'start_a_new_conversation';
  static const String deleteConversation = 'delete_conversation';
  static const String requiredPoints = 'required_points';
  static const String discountPercentage = 'discount_percentage';
  static const String createCodeTitle = 'create_code_title';
  static const String createCodeDescription = 'create_code_description';
  static const String youHaveProductsInYourCartDontForgetThem =
      'you_have_products_in_your_cart_dont_forget_them';
  static const String theRestaurantIsCurrentlyClosed =
      'the_restaurant_is_currently_closed';
  static const String ordersCannotBeAcceptedFromThisBranchAtThisTime =
      'orders_cannot_be_accepted_from_this_branch_at_this_time';
  static const String thisProductIsCurrentlyUnavailable =
      'this_product_is_currently_unavailable';
  static const String thereAreNoRewardsCurrentlyAvailable =
      'there_are_no_rewards_currently_available';

  static String suggestion(int index) => 'suggestion_$index';

  /// Search
  static const String whatDoYouWantToSearchFor =
      'what_do_you_want_to_search_for';
  static const String yourRecentSearchHistory = 'your_recent_search_history';
  static const String mostSearchedForInDajajati =
      'most_searched_for_in_dajajati';
  static const String currentlyUnavailable = 'currently_unavailable';
  static const String notAvailableOnTheMenu = 'not_available_on_the_menu';

  /// Orders
  static const String all = 'all';
  static const String currentOrder = 'current_order';
  static const String deliveredOrders = 'delivered_orders';
  static const String cancelledOrders = 'cancelled_orders';
  static const String orderNumber = 'order_number';
  static const String noOrders = 'no_orders';
  static const String deliveryAddress = 'delivery_address';
  static const String branchAddress = 'branch_address';
  static const String totalAmountIncludingTax = 'total_amount_including_tax';
  static const String discountValue = 'discount_value';
  static const String deliveryCost = 'delivery_cost';
  static const String finalTotal = 'final_total';
  static const String trackOrder = 'track_order';
  static const String cancelOrder = 'cancel_order';
  static const String reOrder = 're_order';
  static const String rateOrder = 'rate_order';
  static const String theOrderIsCancelled = 'the_order_is_cancelled';
  static const String theseItemsAreCurrentlyUnavailable =
      'these_items_are_currently_unavailable';
  static const String doYouWantToReorderWithoutTheUnavailableItems =
      'do_you_want_to_reorder_without_the_unavailable_items';
  static const String qty = 'qty';
  static const String theOrderWasDeliveredSuccessfully =
      'the_order_was_delivered_successfully';
  static const String weWishYouADeliciousMeal = 'we_wish_you_a_delicious_meal';
  static const String rateTheOrderToProvideBetterService =
      'rate_the_order_to_provide_better_service';
  static const String rateYourMealAndDeliveryExperience =
      'rate_your_meal_and_delivery_experience';
  static const String rateTheMeal = 'rate_the_meal';
  static const String rateDeliveryService = 'rate_delivery_service';
  static const String writeYourOpinionOptional = 'write_your_opinion_optional';
  static const String thankYouForYourReviewOfYourOrder =
      'thank_you_for_your_review_of_your_order';
  static const String weAppreciateYourTimeAndHopeToServeYouAgainSoon =
      'we_appreciate_your_time_and_hope_to_serve_you_againSoon';
  static const String ok = 'ok';
  static const String cancelOrder2 = 'cancel_order_2';
  static const String anotherReason = 'another_reason';
  static const String yourOrderHasBeenCancelled =
      'your_order_has_been_cancelled';
  static const String weAreSorryToSeeYourOrderCancelled =
      'we_are_sorry_to_see_your_order_cancelled';
  static const String cancelOrderDescription = 'cancel_order_description';
  static const String expectedDeliveryTime = 'expected_delivery_time';
  static const String expectedPickUpTime = 'expected_pick_up_time';
  static const String details = 'details';
  static const String currentOrder1 = 'current_order_1';
  static const String doneOrder = 'done_order';
  static const String cancelledOrder = 'cancelled_order';
  static const String deliverAt = 'deliver_at';
  static const String inActiveProductsDescription = 'in_active_products_description';

  /// Profile
  static const String profile = 'profile';
  static const String identificationNumber = 'identification_number';
  static const String myAddresses = 'my_addresses';
  static const String myFavorite = 'my_favorite';
  static const String myCodes = 'my_codes';
  static const String inviteFriends = 'invite_friends';
  static const String language = 'language';
  static const String privacyPolicy = 'privacy_policy';
  static const String getHelp = 'get_help';
  static const String aboutTheApp = 'about_the_app';
  static const String joinDajajatiTeam = 'join_dajajati_team';
  static const String deleteMyAccount = 'delete_my_account';
  static const String logout = 'logout';
  static const String changeLanguage = 'change_language';
  static const String english = 'english';
  static const String arabic = 'arabic';
  static const String imGivingYouASpecialGiftForAFriend =
      'im_giving_you_a_special_gift_for_a_friend';
  static const String theValueOfTheGiftIsIncreasing =
      'the_value_of_the_gift_is_increasing';
  static const String youGetXPoints = 'you_get_x_points';
  static const String inviteFriendsDescription = 'invite_friends_description';
  static const String frequentlyAskedQuestions = 'frequently_asked_questions';
  static const String contactSupport = 'contact_support';
  static const String aboutAppDescription = 'about_app_description';
  static const String changeMyProfileInformation =
      'change_my_profile_information';
  static const String fullName = 'full_name';
  static const String contactNumber = 'contact_number';
  static const String governorate = 'governorate';
  static const String academicAchievement = 'academic_achievement';
  static const String jobTitle = 'job_title';
  static const String numberOfYearsOfExperience =
      'number_of_years_of_experience';
  static const String aboutYou = 'aboutYou';
  static const String submitAMembershipApplication =
      'submit_a_membership_application';
  static const String welcomeToDajajatiTitle = 'welcome_to_dajajati_title';
  static const String welcomeToDajajatiDescription =
      'welcome_to_dajajati_description';
  static const String shareCodeDescription = 'share_code_description';
  static const String yourAccountHasBeenDeleted =
      'your_account_has_been_deleted';
  static const String weAreSorryToSeeYouLeave = 'we_are_sorry_to_see_you_leave';
  static const String deleteAccountDesc = 'delete_account_desc';
  static const String deleteAccountTitle1 = 'delete_account_title_1';
  static const String deleteAccountDesc1 = 'delete_account_desc_1';
  static const String deleteAccountTitle2 = 'delete_account_title_2';
  static const String deleteAccountDesc2 = 'delete_account_desc_2';
  static const String deleteAccountTitle3 = 'delete_account_title_3';
  static const String deleteAccountDesc3 = 'delete_account_desc_3';
  static const String deleteAccountTitle4 = 'delete_account_title_4';
  static const String deleteAccountDesc4 = 'delete_account_desc_4';
  static const String youDontHaveAnyPromoCodesYet =
      'you_dont_have_any_promo_codes_yet';

  /// Notifications
  static const String notifications = 'notifications';
  static const String noNotifications = 'no_notifications';
  static const String readAllNotification = 'read_all_notification';

  /// Cart
  static const String yourCart = 'your_cart';
  static const String youWillReceiveFreeDeliveryWhenTheCartValueReaches =
      'you_will_receive_free_delivery_when_the_cart_value_reaches';
  static const String orderSummary = 'order_summary';
  static const String addMore = 'add_more';
  static const String continueOrder = 'continue_order';
  static const String bill = 'bill';
  static const String receiptFromBranch = 'receipt_from_branch';
  static const String setDeliveryTime = 'set_delivery_time';
  static const String yourOrderWillTakeXMinutesToPrepare =
      'your_order_will_take_x_minutes_to_prepare';
  static const String atPresent = 'at_present';
  static const String specificTime = 'specific_time';
  static const String scheduleAPickupTime = 'schedule_a_pickup_time';
  static const String paymentMethod = 'payment_method';
  static const String cash = 'cash';
  static const String addTheDiscountCodeIfAvailable =
      'add_the_discount_code_if_available';
  static const String discountCode = 'discount_code';
  static const String accept = 'accept';
  static const String finalInvoice = 'final_invoice';
  static const String item = 'item';
  static const String submitOrder = 'submit_order';
  static const String changeOfDeliveryAddress = 'change_of_delivery_address';
  static const String changeAddress = 'change_address';
  static const String itemNotAvailableDescription =
      'item_not_available_description';
  static const String peakTimeDescription = 'peak_time_description';
  static const String thankYouForYourOrderFromDajajati =
      'thank_you_for_your_order_from_dajajati';
  static const String yourOrderIsBeingProcessedAndWillReachYouAsSoonAsPossible =
      'your_order_is_being_processed_and_will_reach_you_as_soon_as_possible';
  static const String cartIsEmpty = 'cart_is_empty';
  static const String deleteCartDescription = 'delete_cart_description';
  static const String changeBranchDescription = 'change_branch_description';
  static const String pleaseSelectAddress = 'please_select_address';
  static const String upsellTitle = 'upsell_title';
  static const String upsellDescription = 'upsell_description';
  static const String youSavedXOnThisOrder = 'you_saved_x_on_this_order';
  static const String viewCart = 'view_cart';
  static const String closedBranchDescription = 'closed_branch_description';

  // Offers
  static const String buyXGetY = 'buy_x_get_y';
  static const String bundle = 'bundle';
  static const String orderDiscount = 'order_discount';
  static const String freeDelivery = 'free_delivery';
  static const String firstOrder = 'first_order';
  static const String userBirthday = 'user_birthday';
  static const String dajajtiBirthday = 'dajajti_birthday';
  static const String happyHour = 'happy_hour';
  static const String referralReward = 'referral_reward';
  static const String vipCustomer = 'vip_customer';
  static const String buyXGetYOfferApplied = 'buy_x_get_y_offer_applied';
  static const String bundleDiscountApplied = 'bundle_discount_applied';
  static const String orderDiscountApplied = 'order_discount_applied';
  static const String freeDeliveryApplied = 'free_delivery_applied';
  static const String firstOrderDiscount = 'first_order_discount';
  static const String birthdayOfferApplied = 'birthday_offer_applied';
  static const String dajajatiBirthdayOfferApplied =
      'dajajati_birthday_offer_applied';
  static const String happyHourDiscount = 'happy_hour_discount';
  static const String referralRewardApplied = 'referral_reward_applied';
  static const String vipDiscountApplied = 'vip_discount_applied';

  // Contact Us
  static const String thanksForChoosingDajajati = 'thanks_for_choosing_dajajati';
  static const String forInquiriesContactUs = 'for_inquiries_contact_us';
  static const String customerServiceDamascus = 'customer_service_damascus';
  static const String shortNumber = 'short_number';
  static const String mobile = 'mobile';
  static const String aleppoGovernorate = 'aleppo_governorate';
  static const String landline1 = 'landline_1';
  static const String landline2 = 'landline_2';
  static const String complaintsService = 'complaints_service';
  static const String website = 'website';
  static const String ourWebsite = 'our_website';
  static const String facebook = 'facebook';
  static const String dajajatiBroastedAndShawarma = 'dajajati_broasted_and_shawarma';
}
