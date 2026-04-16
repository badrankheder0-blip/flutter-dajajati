import 'package:dajajati/app/core/services/firebase_service.dart';
import 'package:dajajati/features/address/data/apis/address_apis.dart';
import 'package:dajajati/features/address/domain/repository/address_repository.dart';
import 'package:dajajati/features/auth/data/api/auth_apis.dart';
import 'package:dajajati/features/auth/domain/repository/auth_repository.dart';
import 'package:dajajati/features/cart/data/apis/cart_apis.dart';
import 'package:dajajati/features/cart/domain/repository/cart_repository.dart';
import 'package:dajajati/features/home/data/apis/ai_apis.dart';
import 'package:dajajati/features/home/data/apis/home_apis.dart';
import 'package:dajajati/features/home/data/apis/points_apis.dart';
import 'package:dajajati/features/home/domain/repository/ai_repository.dart';
import 'package:dajajati/features/home/domain/repository/home_repository.dart';
import 'package:dajajati/features/home/domain/repository/points_repository.dart';
import 'package:dajajati/features/notifications/data/apis/notification_apis.dart';
import 'package:dajajati/features/notifications/domain/repository/notification_repository.dart';
import 'package:dajajati/features/orders/data/apis/order_apis.dart';
import 'package:dajajati/features/orders/domain/repository/order_repository.dart';
import 'package:dajajati/features/profile/data/apis/profile_apis.dart';
import 'package:dajajati/features/profile/domain/repository/profile_repository.dart';
import 'package:dajajati/features/search/data/apis/search_apis.dart';
import 'package:dajajati/features/search/domain/repository/search_repository.dart';
import 'package:dajajati/features/shared/bindings/app_global_bindings.dart';
import 'package:dajajati/features/shared/data/apis/shared_apis.dart';
import 'package:dajajati/features/offers/data/apis/offers_apis.dart';
import 'package:dajajati/features/offers/domain/repository/offers_repository.dart';
import 'package:dajajati/features/shared/domain/repository/shared_repository.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dajajati/app/core/http/dio_client.dart';
import 'package:dajajati/app/core/http/network_info.dart';

import '../app/core/services/secure_storage_service.dart';
import '../app/core/services/shared_prefs_service.dart';

Future<void> setupLocator() async {
  /// ─────────────────────────────────────
  /// Services:
  /// ─────────────────────────────────────

  // Firebase Service:
  await FirebaseService.initFirebaseService();

  // Shared Preferences Service:
  await Get.putAsync(() async {
    final prefs = await SharedPreferences.getInstance();
    return SharedPrefsService(prefs);
  }, permanent: true);

  // Secure Storage Service:
  Get.put(SecureStorageService(), permanent: true);

  /// ─────────────────────────────────────
  /// APIs:
  /// ─────────────────────────────────────

  // Auth Apis && Repo
  Get.lazyPut(() => AuthApis(Get.find<DioClient>().getInstance()), fenix: true);
  Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl(), fenix: true);

  // Home Apis && Repo
  Get.lazyPut(() => HomeApis(Get.find<DioClient>().getInstance()), fenix: true);
  Get.lazyPut<HomeRepository>(() => HomeRepositoryImpl(), fenix: true);

  // Address Apis && Repo
  Get.lazyPut(
    () => AddressApis(Get.find<DioClient>().getInstance()),
    fenix: true,
  );
  Get.lazyPut<AddressRepository>(() => AddressRepositoryImpl(), fenix: true);

  // Profile Apis && Repo
  Get.lazyPut(
    () => ProfileApis(Get.find<DioClient>().getInstance()),
    fenix: true,
  );
  Get.lazyPut<ProfileRepository>(() => ProfileRepositoryImpl(), fenix: true);

  // Ai Apis && Repo
  Get.lazyPut(() => AiApis(Get.find<DioClient>().getInstance()), fenix: true);
  Get.lazyPut<AiRepository>(() => AiRepositoryImpl(), fenix: true);

  // search Apis && Repo
  Get.lazyPut(
    () => SearchApis(Get.find<DioClient>().getInstance()),
    fenix: true,
  );
  Get.lazyPut<SearchRepository>(() => SearchRepositoryImpl(), fenix: true);

  // notification Apis && Repo
  Get.lazyPut(
    () => NotificationApis(Get.find<DioClient>().getInstance()),
    fenix: true,
  );
  Get.lazyPut<NotificationRepository>(
    () => NotificationRepositoryImpl(),
    fenix: true,
  );

  // points Apis && Repo
  Get.lazyPut(
    () => PointsApis(Get.find<DioClient>().getInstance()),
    fenix: true,
  );
  Get.lazyPut<PointsRepository>(() => PointsRepositoryImpl(), fenix: true);

  // Cart Apis && Repo
  Get.lazyPut(() => CartApis(Get.find<DioClient>().getInstance()), fenix: true);
  Get.lazyPut<CartRepository>(() => CartRepositoryImpl(), fenix: true);

  // Order Apis && Repo
  Get.lazyPut(
    () => OrderApis(Get.find<DioClient>().getInstance()),
    fenix: true,
  );
  Get.lazyPut<OrderRepository>(() => OrderRepositoryImpl(), fenix: true);

  // Shared Apis && Repo
  Get.lazyPut(
    () => SharedApis(Get.find<DioClient>().getInstance()),
    fenix: true,
  );
  Get.lazyPut<SharedRepository>(() => SharedRepositoryImpl(), fenix: true);

  // Offers Apis && Repo
  Get.lazyPut(
    () => OffersApis(Get.find<DioClient>().getInstance()),
    fenix: true,
  );
  Get.lazyPut<OffersRepository>(() => OffersRepositoryImpl(), fenix: true);

  // Network Info :
  Get.put(NetworkInfo(), permanent: true);

  // Dio:
  Get.put<DioClient>(DioClient(), permanent: true);

  AppGlobalBindings().dependencies();
}
