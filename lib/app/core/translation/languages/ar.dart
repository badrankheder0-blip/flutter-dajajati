import 'package:dajajati/app/core/translation/app_strings.dart';

/// Arabic Translations.
const Map<String, String> ar = {
  // Errors.
  AppStrings.error: 'خطأ!',
  AppStrings.errorsUnknown: 'حدث خطأ ما',
  AppStrings.errorsUnknownDesc: 'يرجى إعادة المحاولة مجددا.',
  AppStrings.errorsConnection: 'لا يوجد إنترنت!',
  AppStrings.errorsConnectionDesc: 'يرجى التحقق من اتصالك.',
  AppStrings.errorsServer: 'حدث مشكلة ما',
  AppStrings.errorsServerDesc:
      'حدث مشكلة ما فريقنا التقني يقوم بحلها\nيرجى إعادة المحاولة .',
  AppStrings.errorsNotFound: 'الصفحة غير متوفرة حاليا',
  AppStrings.errorsNotFoundDesc:
      'عذرًا، لم نتمكن من العثور على الصفحة المطلوبة حالياً .',
  AppStrings.pleaseEnableLocationService: 'الرجاء تفعيل خدمة الموقع',
  AppStrings.pleaseEnableLocationPermission: 'الرجاء تفعيل اذن الموقع',
  AppStrings.errorSelectedTime:
      'يرجى اختيار وقت بين الساعة 12:00 ظهرًا والساعة 12:00 مساءاً',

  // Validator
  AppStrings.vRequired: 'هذا الحقل مطلوب',
  AppStrings.vPhone: 'الرجاء إدخال رقم صحيح',
  AppStrings.vEmail: 'الرجاء إدخال بريد صحيح',

  // SP
  AppStrings.sp: 'ل.س',

  // General.
  AppStrings.generalRetry: 'إعادة المحاولة',
  AppStrings.generalCancel: 'إلغاء',
  AppStrings.generalExit: 'خروج',
  AppStrings.generalSkip: 'تخطي',
  AppStrings.generalNext: 'التالي',
  AppStrings.generalBack: 'رجوع',
  AppStrings.generalSend: 'إرسال',
  AppStrings.generalSave: 'حفظ',
  AppStrings.generalAnd: 'و',
  AppStrings.generalPrivacyPolicy: 'سياسة الخصوصية',
  AppStrings.generalTermsOfUse: 'سياسة الاستخدام',
  AppStrings.generalAdd: 'إضافة',
  AppStrings.generalSuccess: 'تم العملية بنجاح',
  AppStrings.generalUpdate: 'تعديل',
  AppStrings.generalDelete: 'حذف',
  AppStrings.generalDeleteMessage: 'هل انت متاكد من الحذف ؟',
  AppStrings.generalShowMore: 'عرض المزيد',
  AppStrings.generalNoDataFound: 'لا يوجد بيانات',
  AppStrings.generalEdit: 'تعديل',
  AppStrings.generalSuccessMessage: 'تم التعديل بنجاح',
  AppStrings.generalNoDataToDisplay: 'لا توجد بيانات للعرض',
  AppStrings.generalTryAgain: 'إعادة المحاولة',
  AppStrings.skipForNow: 'تخطي الآن',
  AppStrings.appName: 'دجاجتي',
  AppStrings.confirm: 'تأكيد',

  // Welcome
  AppStrings.welcome: 'مرحبا بك في سلسة مطاعم',
  AppStrings.followUp: 'متابعة',
  'on_boarding_title_1': 'دجاجتي… نكهة بتكفي كل الفروع',
  'on_boarding_title_2': 'دجاجتي… أقرب مما تتوقع',
  'on_boarding_title_3': 'خلّي نكهتك المفضّلة أقرب\nمن قبل',
  'on_boarding_description_1': 'من أول bite بتحس إنو الجودة مو بس\nوصف… هي وعد',
  'on_boarding_description_2': 'طلبك بيوصل سخن، بسرعة، وبنفس\nنكهة المطعم.',
  'on_boarding_description_3':
      'سجّل دخولك أو أنشئ حسابك لتوصل\nطلباتك أسرع وتتابع عروض دجاجتي أول\nبأول.',

  // Auth
  AppStrings.login: 'تسجيل الدخول',
  AppStrings.createAccount: 'إنشاء حساب',
  AppStrings.selectCountry: 'حدد البلد',
  AppStrings.dontHaveAnAccountRegisterNow: 'ليس لديك حساب؟ سجل الآن',
  AppStrings.searchByCountryOrPostalCode: 'ابحث حسب البلد أو الرمز البريدي',
  AppStrings.areYouSureAboutThePhoneNumber: 'هل انت متأكد من رقم الهاتف',
  AppStrings.accountVerification: 'التحقق من الحساب',
  AppStrings.theCodeWasSentTo: 'تم إرسال الكود إلى',
  AppStrings.didntReceiveTheCode: 'لم تستلم الرمز ؟',
  AppStrings.resendTheCodeViaSMSTextMessage:
      'إعادة إرسال الرمز برسالة نصية SMS',
  AppStrings.resendTheCodeViaWhatsAppMessage: 'أعد إرسال الرمز عبر واتساب',
  AppStrings.verification: 'تحقق',
  AppStrings.backTo: 'العودة إلى',
  AppStrings.emailOptional: 'الايميل (اختياري)',
  AppStrings.nameRequired: 'الاسم الثلاثي (اجباري)',
  AppStrings.dateRequired: 'تاريخ الميلاد (اجباري)',
  AppStrings.addressRequired: 'تحديد موقعي (اجباري)',
  AppStrings.genderRequired: 'تحديد الجنس (اجباري)',
  AppStrings.male: 'ذكر',
  AppStrings.female: 'انثى',
  AppStrings.aNewVerificationCodeHasBeenSent: 'تم إرسال رمز التحقق الجديد',
  AppStrings.enterYourFriendsCode: 'أدخل رمز صديقك',
  AppStrings.yourFriendsCode: 'رمز صديقك',
  AppStrings.confirmCode: 'تأكيد الرمز',
  AppStrings.iDontHaveAnInvitationCodeFromAFriend: 'ليس لدي كود دعوة من صديق',

  /// Address
  AppStrings.myAddress: 'عنواني',
  AppStrings.addAddress: 'اضافة عنوان',
  AppStrings.addAddressDescription: 'قم باضافة عنوان توصيل جديد',
  AppStrings.addNewAddress: 'أضف عنوان جديد',
  AppStrings.location: 'الموقع',
  AppStrings.addressName: 'اسم العنوان',
  AppStrings.area: 'المنطقة',
  AppStrings.streetName: 'اسم الشارع',
  AppStrings.buildingNumber: 'رقم بناء',
  AppStrings.detailedAddress: 'العنوان التفصيلي',
  AppStrings.locationRequired: 'الموقع مطلوب',

  /// Main
  AppStrings.home: 'الرئيسية',
  AppStrings.search: 'البحث',
  AppStrings.myOrders: 'طلباتي',
  AppStrings.yourAccount: 'حسابك',
  AppStrings.offers: 'العروض',

  /// Home
  AppStrings.orderStatus: 'حالة الطلب',
  AppStrings.delivery: 'توصيل',
  AppStrings.dajajatiPointsStore: 'متجر النقاط دجاجتي',
  AppStrings.point: 'نقطة',
  AppStrings.dajajatech: 'دجاجتيك',
  AppStrings.dajajatechDescription:
      'اسألني عن أي وجبة، رح أساعدك تختار الأفضل وتعرف العروض والخصومات مباشرة .',
  AppStrings.startTheConversation: 'ابدأ المحادثة',
  AppStrings.bestSeller: 'الاكثر مبيعا',
  AppStrings.showAll: 'عرض الكل',
  AppStrings.showDetails: 'عرض التفاصيل',
  AppStrings.whatWouldYouLikeToOrder: 'ماذا تريد ان تطلب ؟',
  AppStrings.isoTitle: '🏅 شهادة سلامة الغذاء – ISO 22000',
  AppStrings.isoDescription:
      'تعمل سلسلة دجاجتي وفق نظام إدارة سلامة الغذاء المعتمد من TQSCI و IAF والمتوافق مع متطلبات المعيار الدولي ISO 22000:2018.',
  AppStrings.dajajatiAi: 'دجاجتي AI',
  AppStrings.dajajatiSmartChat: 'الشات الذكي لدجاجتي',
  AppStrings.suggestionDescription:
      'ببساطة، بدك تطلب بسرعة وبدون حيرة؟ الشات موجود يسهّلها عليك ⚡🍟',
  AppStrings.aiFiledHint: 'اسألني وأنا أساعدك 👌🍔',
  'suggestion_0':
      'بس تحكي للشات شو نفسك تاكل أو إذا عندك حساسية أو تفضيل معين، بيساعدك تختار الوجبة الأنسب إلك 🍗🔥',
  'suggestion_1':
      'مو بس يقترح وجبة، كمان يشرح المكونات وطريقة التقديم وأفضل خيار حسب جوعك 😋📋',
  'suggestion_2':
      'محتار بين وجبتين؟ الشات بيعمل مقارنة سريعة ويوضح الفرق بالسعر، الحجم، والمكونات ⚖️🍔',
  'suggestion_3': 'بيوجهك لأفضل العروض والخصومات المتاحة حاليًا 💸🎉',
  'suggestion_4': 'بيذكّرك بأصنافك المفضلة ويقترح شبيه إلها إذا مو متوفرة ⭐🍔',
  AppStrings.foodSafety: 'سلامة الغذاء',
  AppStrings.foodSafetyDescription:
      ' في “دجاجتي” نؤمن أنّ الطعم اللذيذ ما بيكفي لوحده… السلامة أولاً. لذلك نعمل وفق نظام واضح ومعتمد لإدارة سلامة الغذاء، ونفخر بأن سلسلة “دجاجتي” تطبّق معيار ISO 22000:2018 الخاص بنظام إدارة سلامة الغذاء، وهو معيار دولي يهدف لضمان تقديم غذاء آمن عبر إجراءات دقيقة تغطي مراحل العمل كاملة.\n\n'
      'ما معنى ISO 22000:2018؟\n\n'
      'هو معيار عالمي يضع إطاراً متكاملاً لإدارة سلامة الغذاء داخل المنشآت الغذائية، ويعتمد على تنظيم العمليات، وتحديد المخاطر الغذائية المحتملة، ووضع ضوابط وإجراءات متابعة تضمن سلامة المنتج النهائي باستمرار.\n\n'
      'ماذا يشمل التزام “دجاجتي” ضمن هذا النظام؟\n\n'
      'وفق نطاق الشهادة، يشمل تطبيق نظام سلامة الغذاء لدينا:\n'
      '   • معالجة منتجات الدواجن واللحوم ضمن إجراءات تشغيل واضحة.\n'
      '   • تقديم الوجبات والمشروبات الجاهزة للأكل بما يضمن سلامتها عند التقديم للعميل.\n\n'
      'كيف ينعكس ذلك عليكم كعملاء؟\n\n'
      'لأن النظام مبني على إجراءات ومتابعة مستمرة، فهذا يعني لكم:\n'
      '   • ثقة أكبر بأن وجبتكم تمر ضمن خطوات منظمة من التحضير حتى التقديم.\n'
      '   • جودة ثابتة في كل زيارة، لأن العمل لا يعتمد على الاجتهاد الفردي فقط، بل على نظام واضح.\n'
      '   • التزام أعلى بالنظافة والتعامل الصحيح مع المنتجات الغذائية، خصوصاً الدواجن واللحوم والوجبات الجاهزة للأكل.\n\n'
      'معلومات الشهادة\n'
      '   • المعيار: ISO 22000:2018\n'
      '   • رقم التسجيل: SY426-FS\n'
      '   • تاريخ الاعتماد: 23 يوليو 2025\n'
      '   • صالحة حتى: 22 يوليو 2028\n\n'
      'كلمتنا لكم\n\n'
      'سلامة غذائكم مسؤوليتنا… ونحن ملتزمون بأن تكون تجربة “دجاجتي” لذيذة وآمنة في كل مرة تختاروننا فيها.',
  AppStrings.chooseTheExtraAddOns: 'اختر الاضافات الاكسترا',
  AppStrings.pleaseLetUsKnowIfYouHaveAnyAdditionalComments:
      'ملاحظات إضافية أخبرنا بها ....',
  AppStrings.addToCart: 'أضف الى السلة',
  AppStrings.orderDetails: 'تفاصيل الطلب',
  AppStrings.contactCustomerService: 'التواصل مع خدمة العملاء',
  AppStrings.dajajatiChainBranches: 'افرع سلسلة دجاجتي',
  AppStrings.selectTheOrderProcess: 'اختر عملية الطلب',
  AppStrings.deliveryOfTheOrderToTheSpecifiedLocation:
      'توصيل الطلب الى الموقع المحدد',
  AppStrings.iWillPickUpTheOrderMyselfFromTheSpecifiedBranch:
      'استلام الطلب بنفسي من الفرع المحدد',
  AppStrings.confirmReceiveOrderDescription:
      'أنت على وشك إتمام طلب استلام، وسيكون عليك استلام الطلب بنفسك من الفرع المختار',
  AppStrings.rateYourExperienceWithDajajatiSmartChat:
      'قيم تجربتك مع الشات الذكي لدجاجتي',
  AppStrings.rate: 'تقييم',
  AppStrings.pointStore: 'متجر النقاط',
  AppStrings.replacePoints: 'تبديل النقاط',
  AppStrings.replacePointsForCode: 'استبدل النقاط الى كود',
  AppStrings.favoriteEmpty: 'المفضلة فارغة',
  AppStrings.availableInAllBranches: 'متوفر في كل الفروع',
  AppStrings.pleaseSelectAllRequiredOptions:
      'يرجى تحديد جميع الخيارات المطلوبة',
  AppStrings.addedToCartSuccessfully: 'تمت الإضافة إلى السلة بنجاح',
  AppStrings.previousConversations: 'محادثاتك السابقة',
  AppStrings.chatArchive: 'أرشيف المحادثات',
  AppStrings.startANewConversation: 'بدأ محادثة جديدة',
  AppStrings.deleteConversation: 'حذف المحادثة',
  AppStrings.requiredPoints: 'النقاط المطلوبة',
  AppStrings.discountPercentage: 'نسبة الخصم',
  AppStrings.createCodeTitle: 'تم إنشاء كود استبدال النقاط',
  AppStrings.createCodeDescription:
      'لقد قمتَ باستبدال نقاطك بنجاح.  استخدم الكود التالي عند إتمام الطلب للاستفادة من الخصم أو العرض المختار.   الكود صالح للاستخدام مرة واحدة فقط',
  AppStrings.youHaveProductsInYourCartDontForgetThem:
      'لديك منتجات في السلة لا تنساها',
  AppStrings.theRestaurantIsCurrentlyClosed: 'المطعم مغلق حاليا',
  AppStrings.ordersCannotBeAcceptedFromThisBranchAtThisTime:
      'لا يمكن استلام طلبات من هذا الفرع حاليا',
  AppStrings.thisProductIsCurrentlyUnavailable: 'هذا المنتج غير متوفر حاليا',
  AppStrings.thereAreNoRewardsCurrentlyAvailable: 'لا توجد مكافآت متاحة حالياً.',
  'receive': 'استلام',
  'eligible': 'محققة',
  'notEligible': 'غير محققة',
  'active': 'فعال',
  'notActive': 'غير فعال',

  /// Search
  AppStrings.whatDoYouWantToSearchFor: 'عن ماذا تريد ان تبحث .....',
  AppStrings.yourRecentSearchHistory: 'سجل البحث الاخير الخاص بك',
  AppStrings.mostSearchedForInDajajati: 'الاكثر بحثا في دجاجتي',
  AppStrings.currentlyUnavailable: 'غير متوفر حاليا',
  AppStrings.notAvailableOnTheMenu: 'غير متوفر ضمن المنيو',

  /// Orders
  AppStrings.all: 'الكل',
  AppStrings.currentOrder: 'الطلب الحالي',
  AppStrings.deliveredOrders: 'الطبات المنفذة',
  AppStrings.cancelledOrders: 'الطلبات الملغاة',
  AppStrings.orderNumber: 'رقم الطلب',
  AppStrings.noOrders: 'لا يوجد طلبات',
  AppStrings.deliveryAddress: 'عنوان التوصيل',
  AppStrings.branchAddress: 'عنوان الفرع',
  AppStrings.totalAmountIncludingTax: 'المبلغ الإجمالي(شامل الضربية)',
  AppStrings.discountValue: 'قيمة الحسم',
  AppStrings.deliveryCost: 'قيمة التوصيل',
  AppStrings.finalTotal: 'المجموع النهائي',
  AppStrings.trackOrder: 'تتبع الطلب',
  AppStrings.cancelOrder: 'حذف الطلب',
  AppStrings.reOrder: 'إعادة الطلب',
  AppStrings.rateOrder: 'تقييم الطلب',
  AppStrings.theOrderIsCancelled: 'الطلب ملغى',
  AppStrings.theseItemsAreCurrentlyUnavailable: 'هذه الاصناف غير متوفرة حاليا',
  AppStrings.doYouWantToReorderWithoutTheUnavailableItems:
      'هل تريد إعادة الطلب من دون الاصناف الغير متوفرة ؟',
  AppStrings.qty: 'عدد',
  AppStrings.theOrderWasDeliveredSuccessfully: 'تم تسليم الطلب بنجاح',
  AppStrings.weWishYouADeliciousMeal: 'نتمنى لك وجبة شهية !',
  AppStrings.rateTheOrderToProvideBetterService: 'قيم الطلب لتقديم خدمة افضل',
  AppStrings.rateYourMealAndDeliveryExperience:
      'قم بتقييم تجربتك للوجبة و لخدمة التوصيل',
  AppStrings.rateTheMeal: 'تقيم الوجبة',
  AppStrings.rateDeliveryService: 'تقيم خدمة التوصيل',
  AppStrings.writeYourOpinionOptional: 'اكتب رأيك... (اختياري)',
  AppStrings.thankYouForYourReviewOfYourOrder: 'شكرا لتقييمك طلبك',
  AppStrings.weAppreciateYourTimeAndHopeToServeYouAgainSoon:
      'نحن نقدر وقتك ونأمل أن نخدمك مرة أخرى قريبا!',
  AppStrings.ok: 'تم',
  AppStrings.cancelOrder2: 'إلغاء الطلب',
  AppStrings.anotherReason: 'سبب آخر...',
  AppStrings.yourOrderHasBeenCancelled: 'تم إلغاء طلبك',
  AppStrings.weAreSorryToSeeYourOrderCancelled: 'نحن نأسف لرؤية طلبك يلغى. 😔',
  AppStrings.cancelOrderDescription:
      'نحن نسعى دائمًا إلى التحسين، ونأمل أن نخدمك بشكل أفضل في المرة القادمة!',
  AppStrings.expectedDeliveryTime: 'وقت التسليم المتوقع',
  AppStrings.expectedPickUpTime: 'وقت الاستلام المتوقع',
  AppStrings.details: 'التفاصيل',
  AppStrings.currentOrder1: 'طلب حالي',
  AppStrings.doneOrder: 'طلب منفذ',
  AppStrings.cancelledOrder: 'طلب ملغى',
  AppStrings.deliverAt: 'وقت الاستلام',
  AppStrings.inActiveProductsDescription: 'عذرا لا يمكنك اعادة الطلب هناك بعض المنتجات غير متوفرة حاليا',
  'pendingFromCashier': '',
  'pendingFromCustomerCare': 'طلبك قيد التأكيد من خدمة العملاء',
  'rejected': 'تم رفض الطلب',
  'approved': 'طلبك قيد التحضير',
  'inKitchen': 'طلبك في المطبخ يتم الان تحضيره',
  'outForDelivery': 'طلبك في الطريق اليك مع السائق',
  'delivered': 'تم التوصيل',
  'readyToPickUp': 'طلبك جاهز الرجاء التوجه الى الفرع المحدد لاستلامه',

  /// Profile
  AppStrings.profile: 'الملف الشخصي',
  AppStrings.identificationNumber: 'الرقم التعريفي',
  AppStrings.myAddresses: 'عناويني',
  AppStrings.myFavorite: 'مفضلتي',
  AppStrings.myCodes: 'كوداتي',
  AppStrings.inviteFriends: 'دعوة الاصدقاء',
  AppStrings.language: 'اللغة',
  AppStrings.privacyPolicy: 'سياسة الخصوصية',
  AppStrings.getHelp: 'الحصول على مساعدة',
  AppStrings.aboutTheApp: 'حول التطبيق',
  AppStrings.joinDajajatiTeam: 'انضم الى فريق دجاجتي',
  AppStrings.deleteMyAccount: 'حذف حسابي',
  AppStrings.logout: 'تسجيل الخروج',
  AppStrings.changeLanguage: 'تغير اللغة',
  AppStrings.english: 'English',
  AppStrings.arabic: 'العربية',
  AppStrings.imGivingYouASpecialGiftForAFriend: 'اهدي صديقك هدية مميزة',
  AppStrings.theValueOfTheGiftIsIncreasing: 'قيمة الهدية متزايدة',
  AppStrings.youGetXPoints: 'تحصل على @value نقطة',
  AppStrings.inviteFriendsDescription:
      'الرصيد لح يكون ضمن متجر النقاط يمكنك استبداله الى حسم توصيل او حسم على الطلب اجمالا',
  AppStrings.frequentlyAskedQuestions: 'الاسئلة المتكررة',
  AppStrings.contactSupport: 'التواصل مع الدعم',
  AppStrings.aboutAppDescription:
      'تطبيق “دجاجتي” هو بوابتكم السريعة لعالم النكهات الشهية… من خلاله بتقدروا تتصفحوا المنيو بكل سهولة، تطلبوا وجبتكم المفضلة خلال دقائق، وتتابعوا طلبكم خطوة بخطوة لتوصلكم تجربة مريحة وسلسة من أول ضغطة حتى استلام الطلب.هدفنا إننا نقرّب “دجاجتي” منكم أكثر، ونخلي طلب وجبتكم أسهل، أسرع، وأوضح بأي وقت ومن أي مكان.\n\nنبذة عنا\n\n تأسست مطاعم دجاجتي عام2018 وتميزت بهوية بصرية بالألوان الأصفر والأسود، وأثبتت وجودها بفترة قياسية من خلال ما تقدمه من تنوع كبير في وجبات الدجاج والشاورما وبنكهات فريدة تحت شعار:\n((خلطة مافيها غلطة))\nفكانت الرقم الصعب في عالم التميز.وللوصول لهذه الغاية نتبع مجموعة من السياسات والرؤى لتحقيق هدف المؤسسة نحو الجودة واكتساب رضا عملائنا وزبائننا الكرام.\n\nهدفنا\n\nشكراً لاختياركم “دجاجتي” لتلبية رغباتكم في عالم النكهات اللذيذة. نعدكم بتقديم أفضل تجربة طعام مع كل زيارة، حيث نسعى دائمًا لتقديم جودة عالية وخدمة مميزة. نأمل أن تكونوا قد استمتعتم بوجبتكم، ونتطلع إلى خدمتكم مرة أخرى قريباً. لا تترددوا في العودة لتجربة المزيد من أطباقنا الشهية التي سترضي جميع أذواقكم. ألف صحة وعافية.',
  AppStrings.changeMyProfileInformation: 'تغيير معلومات ملفي الشخصي',
  AppStrings.fullName: 'الاسم الكامل',
  AppStrings.contactNumber: 'رقم التواصل',
  AppStrings.governorate: 'مكان الاقامة',
  AppStrings.academicAchievement: 'التحصيل الدراسي',
  AppStrings.jobTitle: 'العمل السابق',
  AppStrings.numberOfYearsOfExperience: 'عدد سنين الخبرة',
  AppStrings.aboutYou: 'نبذة عنك',
  AppStrings.submitAMembershipApplication: 'ارسال طلب الانضمام',
  AppStrings.welcomeToDajajatiTitle: 'أهلًا بك في دجاحتي 🍗🔥',
  AppStrings.welcomeToDajajatiDescription:
      'استلمنا طلبك للانضمام إلى فريقنا، وهو الآن قيد المعالجة.  نحن نبحث دائمًا عن أشخاص مميزين مثلك، وسنتواصل معك قريبًا في حال تم اختيارك.  شكرًا لثقتك بنا 🤍',
  AppStrings.shareCodeDescription:
      'انشر الكود بين أصحابك وخليهم يكسبوا نقاط مجانية.\nالكود هو: @value',
  AppStrings.yourAccountHasBeenDeleted: 'تم حذف حسابك',
  AppStrings.weAreSorryToSeeYouLeave: 'نأسف لرؤيتك تغادر!  😔',
  AppStrings.deleteAccountDesc:
      'إذا كانت هناك أي طريقة يمكننا مساعدتك فيها، فلا تتردد في التواصل معنا. نتمنى لك كل التوفيق في المستقبل!',
  AppStrings.deleteAccountTitle1: 'تحذير حول حذف الحساب',
  AppStrings.deleteAccountDesc1:
      'يرجى قراءة هذا التحذير بعناية قبل حذف حسابك. إليك بعض المعلومات الهامة التي يجب عليك مراعاتها:',
  AppStrings.deleteAccountTitle2: '1. فقدان البيانات:',
  AppStrings.deleteAccountDesc2:
      'بحذف حسابك، ستفقد جميع البيانات المتعلقة بحسابك، بما في ذلك تاريخ الشراء, العناوين المحفوظة و تفضيلات المنتجات المحفوظة.',
  AppStrings.deleteAccountTitle3: '2. لا يمكن استرداد الحساب:',
  AppStrings.deleteAccountDesc3:
      'بمجرد حذف الحساب، لن يكون بإمكانك استرداده. تأكد من أنك قد قمت بالتفكير في هذا القرار بعناية.',
  AppStrings.deleteAccountTitle4: 'تنبيه',
  AppStrings.deleteAccountDesc4:
      'قبل الاستمرار، يرجى التأكد من قراءة جميع المعلومات بعناية والتأكد من أنك قد قررت حقًا حذف حسابك.',
  AppStrings.youDontHaveAnyPromoCodesYet: 'ليس لديك أي رموز ترويجية حتى الآن.',

  /// Notifications
  AppStrings.notifications: 'الاشعارات',
  AppStrings.noNotifications: 'لا يوجد اشعارات',
  AppStrings.readAllNotification: 'تعيين الكل كمقروء',

  /// Cart
  AppStrings.yourCart: 'سلتك',
  AppStrings.youWillReceiveFreeDeliveryWhenTheCartValueReaches:
      'سوف تحصل على توصيل مجاني عندما تصبح قيمة السلة @value',
  AppStrings.orderSummary: 'ملخص الطلب',
  AppStrings.addMore: 'إضافة المزيد',
  AppStrings.continueOrder: 'متابعة الطلب',
  AppStrings.bill: 'الفاتورة',
  AppStrings.receiptFromBranch: 'استلام من',
  AppStrings.setDeliveryTime: 'تحديد وقت الاستلام',
  AppStrings.yourOrderWillTakeXMinutesToPrepare:
      'سوف يستغرق طلبكم للتجيهز @value دقيقة',
  AppStrings.atPresent: 'في الوقت الحالي',
  AppStrings.specificTime: 'وقت محدد',
  AppStrings.scheduleAPickupTime: 'جدولة موعد الاستلام',
  AppStrings.paymentMethod: 'طريقة الدفع',
  AppStrings.cash: 'كاش',
  AppStrings.addTheDiscountCodeIfAvailable: 'أضف كود الحسم (إن وجد)',
  AppStrings.discountCode: 'كود الحسم ...',
  AppStrings.accept: 'تطبيق',
  AppStrings.finalInvoice: 'الفاتورة النهائية',
  AppStrings.item: 'صنف',
  AppStrings.submitOrder: 'أرسل الطلب',
  AppStrings.changeOfDeliveryAddress: 'تغير عنوان التوصيل',
  AppStrings.changeAddress: 'تغير العنوان',
  AppStrings.itemNotAvailableDescription:
      'هناك صنف اخترته متوفر في فرع مشروع دمر بعيد عن موقعك، مما قد يؤدي إلى تأخير الطلب لمدة 20 دقيقة إضافية عن الوقت المتوقع',
  AppStrings.peakTimeDescription:
      'نظرًا لكون هذا الوقت من أوقات الذروة، قد يتأخر تسليم طلبكم لمدة إضافية عن الوقت المتوقع.',
  AppStrings.thankYouForYourOrderFromDajajati: 'نشكرك على طلبك من دجاجتي!',
  AppStrings.yourOrderIsBeingProcessedAndWillReachYouAsSoonAsPossible:
      'طلبك قيد المعالجة، وسيصل إليك بأقرب وقت 🍗✨',
  AppStrings.cartIsEmpty: 'سلتك فارغة',
  AppStrings.deleteCartDescription:
      'عند تبديل طريقة الطلب، سيتم حذف جميع المنتجات من السلة الحالية. هل ترغب بالمتابعة؟',
  AppStrings.changeBranchDescription:
      'المنتجات قد تختلف بين الفروع، لذلك سيتم حذف السلة عند تغيير الفرع.',
  AppStrings.pleaseSelectAddress: 'الرجاء تحديد العنوان',
  AppStrings.upsellTitle: 'كمل طلبك؟',
  AppStrings.upsellDescription:
      'قبل ما تنتقل للدفع، في إضافات بسيطة بتكمل طلبك وبتزبط معه، جرب تختار شي خفيف.',
  AppStrings.youSavedXOnThisOrder: 'لقد وفرت @value على هذا الطلب 🎉',
  AppStrings.viewCart: 'عرض السلة',
  AppStrings.closedBranchDescription: 'لا يمكنك الطلب حاليا من هذا الفرع',

  // Offers
  AppStrings.buyXGetY: 'اشتري @x و احصل على @y مجانا',
  AppStrings.bundle: 'بكج العائلة',
  AppStrings.orderDiscount: 'order_discount',
  AppStrings.freeDelivery: 'free_delivery',
  AppStrings.firstOrder: 'first_order',
  AppStrings.userBirthday: 'user_birthday',
  AppStrings.dajajtiBirthday: 'dajajti_birthday',
  AppStrings.happyHour: 'ساعة الغفلة',
  AppStrings.referralReward: 'referral_reward',
  AppStrings.vipCustomer: 'vip_customer',
  AppStrings.buyXGetYOfferApplied: 'تم تطبيق عرض اشترِ X واحصل على Y',
  AppStrings.bundleDiscountApplied: 'تم تطبيق خصم البكج',
  AppStrings.orderDiscountApplied: 'تم تطبيق خصم على الطلب',
  AppStrings.freeDeliveryApplied: 'تم تطبيق خصم على التوصيل',
  AppStrings.firstOrderDiscount: 'خصم على الطلب الأول',
  AppStrings.birthdayOfferApplied: '🎉 تم تطبيق عرض عيد ميلادك',
  AppStrings.dajajatiBirthdayOfferApplied: '🎉 تم تطبيق عرض عيد ميلاد دجاجاتي',
  AppStrings.happyHourDiscount: '⏰ خصم ساعة التخفيضات',
  AppStrings.referralRewardApplied: 'تم تطبيق مكافأة الإحالة',
  AppStrings.vipDiscountApplied: 'تم تطبيق خصم VIP',

  // Contact Us
  AppStrings.thanksForChoosingDajajati: 'شكرا لاختياركم سلسة مطاعم دجاجتي 💛',
  AppStrings.forInquiriesContactUs: 'للاستفسار يرجى التواصل على الأرقام التالية :',
  AppStrings.customerServiceDamascus: 'خدمة الزبائن محافظة دمشق',
  AppStrings.shortNumber: 'رباعي',
  AppStrings.mobile: 'موبايل',
  AppStrings.aleppoGovernorate: 'محافظة حلب',
  AppStrings.landline1: 'أرضي 1',
  AppStrings.landline2: 'أرضي 2',
  AppStrings.complaintsService: 'خدمة الشكاوي',
  AppStrings.website: 'الموقع الالكتروني',
  AppStrings.ourWebsite: 'موقعنا',
  AppStrings.facebook: 'فيسبوك',
  AppStrings.dajajatiBroastedAndShawarma: 'بروستد و شاورما دجاجتي',
};
