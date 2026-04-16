import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/services/app_icon_service.dart';
import 'package:dajajati/features/address/controllers/my_address_controller.dart';
import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:dajajati/features/home/data/enum/ordering_process.dart';
import 'package:dajajati/features/home/data/mapper/home_mapper.dart';
import 'package:dajajati/features/home/data/models/point_progress_model.dart';
import 'package:dajajati/features/home/domain/entities/branch_entity.dart';
import 'package:dajajati/features/home/domain/entities/category_entity.dart';
import 'package:dajajati/features/home/domain/entities/point_progress_entity.dart';
import 'package:dajajati/features/home/domain/entities/product_entity.dart';
import 'package:dajajati/features/home/domain/entities/slider_entity.dart';
import 'package:dajajati/features/home/domain/repository/home_repository.dart';
import 'package:dajajati/features/home/domain/repository/points_repository.dart';
import 'package:dajajati/features/home/ui/widgets/home_widgets/app_pop_up_dialog.dart';
import 'package:dajajati/features/main/controllers/main_controller.dart';
import 'package:dajajati/features/notifications/domain/repository/notification_repository.dart';
import 'package:dajajati/features/profile/controllers/profile_controller.dart';
import 'package:dajajati/features/shared/data/mapper/base_pagination_mapper.dart';
import 'package:dajajati/features/shared/data/models/base_pagination_model.dart';
import 'package:dajajati/features/shared/data/params/pagination_params.dart';
import 'package:dajajati/features/shared/domain/entities/base_pagination_entity.dart';
import 'package:dajajati/features/shared/domain/entities/popup_entity.dart';
import 'package:dajajati/features/shared/domain/repository/shared_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController with ApiHelperMixin {
  final _homeRepo = Get.find<HomeRepository>();
  final _notificationRepo = Get.find<NotificationRepository>();
  final _pointsRepo = Get.find<PointsRepository>();
  final myAddressController = Get.find<MyAddressController>();
  final profileController = Get.find<ProfileController>();
  final mainController = Get.find<MainController>();
  final cartController = Get.find<CartController>();
  final _sharedRepo = Get.find<SharedRepository>();
  final ScrollController scrollController = ScrollController();

  MetaEntity branchesMeta = MetaModel().toDomain();
  int branchesPage = 1;

  final RxInt _currentSliderIndex = 0.obs;
  final Rx<OrderingProcess> _orderProcessValue = OrderingProcess.delivery.obs;
  final RxBool _loadingMostSelles = false.obs;
  final RxList<ProductEntity> _mostSelles = <ProductEntity>[].obs;
  final RxString _errorMostSelles = ''.obs;
  final RxBool _loadingCategories = false.obs;
  final RxList<CategoryEntity> _categories = <CategoryEntity>[].obs;
  final RxString _errorCategories = ''.obs;
  final RxBool _loadingBranches = false.obs;
  final RxBool _loadingBranchesPagination = false.obs;
  final RxList<BranchEntity> _branches = <BranchEntity>[].obs;
  final Rxn<ApiErrorType> _errorBranches = Rxn<ApiErrorType>();
  final RxBool _loadingSlider = false.obs;
  final RxList<SliderEntity> _sliders = <SliderEntity>[].obs;
  final Rxn<String> _errorSlider = Rxn<String>();
  final RxBool _loadingProgressPoint = false.obs;
  final Rx<PointProgressEntity> _progress = PointProgressModel().toDomain().obs;
  final RxInt _notificationCount = 0.obs;

  int get currentSliderIndex => _currentSliderIndex.value;

  OrderingProcess get orderProcessValue => _orderProcessValue.value;

  bool get loadingMostSelles => _loadingMostSelles.value;

  List<ProductEntity> get mostSelles => _mostSelles;

  String get errorMostSelles => _errorMostSelles.value;

  bool get loadingCategories => _loadingCategories.value;

  List<CategoryEntity> get categories => _categories;

  String get errorCategories => _errorCategories.value;

  bool get loadingBranches => _loadingBranches.value;

  bool get loadingBranchesPagination => _loadingBranchesPagination.value;

  List<BranchEntity> get branches => _branches;

  ApiErrorType? get errorBranches => _errorBranches.value;

  bool get loadingSlider => _loadingSlider.value;

  List<SliderEntity> get sliders => _sliders;

  String? get errorSlider => _errorSlider.value;

  bool get loadingProgressPoint => _loadingProgressPoint.value;

  PointProgressEntity get progress => _progress.value;

  int get notificationCount => _notificationCount.value;

  set currentSliderIndex(int value) => _currentSliderIndex.value = value;

  set orderProcessValue(OrderingProcess value) =>
      _orderProcessValue.value = value;

  set loadingMostSelles(bool value) => _loadingMostSelles.value = value;

  set mostSelles(List<ProductEntity> value) => _mostSelles.value = value;

  set errorMostSelles(String value) => _errorMostSelles.value = value;

  set loadingCategories(bool value) => _loadingCategories.value = value;

  set categories(List<CategoryEntity> value) => _categories.value = value;

  set errorCategories(String value) => _errorCategories.value = value;

  set loadingBranches(bool value) => _loadingBranches.value = value;

  set branches(List<BranchEntity> value) => _branches.value = value;

  set errorBranches(ApiErrorType? value) => _errorBranches.value = value;

  set loadingSlider(bool value) => _loadingSlider.value = value;

  set sliders(List<SliderEntity> value) => _sliders.value = value;

  set errorSlider(String? value) => _errorSlider.value = value;

  set loadingBranchesPagination(bool value) =>
      _loadingBranchesPagination.value = value;

  set loadingProgressPoint(bool value) => _loadingProgressPoint.value = value;

  set progress(PointProgressEntity value) => _progress.value = value;

  set notificationCount(int value) => _notificationCount.value = value;

  void onSliderChanged(int index) {
    currentSliderIndex = index;
  }

  void onOrderProcessChanged(OrderingProcess process) {
    orderProcessValue = process;
    refreshHome();
  }

  Future<void> getMostSellesProduct() async {
    await executeApi(
      action: () async {
        loadingMostSelles = true;
        errorMostSelles = '';
        final params = PaginationParams(page: 1, size: 10);
        final data = await _homeRepo.getTopSalesList(params: params);
        mostSelles = data.data;
      },
      errorHandler: (e) => errorMostSelles = e.message ?? '',
      after: () => loadingMostSelles = false,
    );
  }

  Future<void> getCategories() async {
    await executeApi(
      action: () async {
        loadingCategories = true;
        errorCategories = '';
        final params = PaginationParams(page: 1, size: 50);
        final data = await _homeRepo.getCategories(params: params);
        categories = data.data;
      },
      errorHandler: (e) => errorCategories = e.message ?? '',
      after: () => loadingCategories = false,
    );
  }

  Future<void> getSliders() async {
    await executeApi(
      action: () async {
        loadingSlider = true;
        errorSlider = null;
        sliders = await _homeRepo.getHomeSlider();
      },
      errorHandler: (e) => errorSlider = e.message,
      after: () => loadingSlider = false,
    );
  }

  Future<void> getBranches({bool isPaginate = false}) async {
    await executeApi(
      action: () async {
        if (isPaginate) {
          loadingBranchesPagination = true;
        } else {
          loadingBranches = true;
          branchesPage = 1;
          branches.clear();
        }
        errorBranches = null;
        final data = await _homeRepo.getBranches(
          params: PaginationParams(page: branchesPage, size: 10),
        );
        branches.addAll(data.data);
        branchesMeta = data.meta;
        branchesPage++;
      },
      errorHandler: (error) => errorBranches = error.type,
      after: () {
        loadingBranches = false;
        loadingBranchesPagination = false;
      },
    );
  }

  Future<void> getPointProgress() async {
    await executeApi(
      action: () async {
        loadingProgressPoint = true;
        progress = await _pointsRepo.getPointProgress();
      },
      after: () => loadingProgressPoint = false,
    );
  }

  Future<void> refreshHome() async {
    switch (orderProcessValue) {
      case OrderingProcess.delivery:
        loadingSlider = true;
        loadingCategories = true;
        loadingMostSelles = true;
        loadingProgressPoint = true;
        await getPointProgress();
        await getSliders();
        await getCategories();
        await getMostSellesProduct();
      case OrderingProcess.receive:
        loadingBranches = true;
        loadingProgressPoint = true;
        await getPointProgress();
        await getBranches();
    }
    getNotificationCount();
    mainController.getDoneOrders();
  }

  Future<void> getAppDialog() async {
    await executeApi(
      action: () async {
        final data = await _sharedRepo.getPopUp();
        if (data.id != 0) {
          openAppDialog(data);
        }
      },
    );
  }

  Future<void> getAppIcon() async {
    await executeApi(
      action: () async {
        final data = await _sharedRepo.getAppIcon();
        if (data.name.isNotEmpty) {
          AppIconService.changeIcon(iconName: data.name);
        }
      },
    );
  }

  void openAppDialog(PopupEntity data) {
    Get.generalDialog(
      barrierDismissible: true,
      barrierLabel: '',
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) {
        return AppPopUpDialog(item: data);
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(animation),
          child: Opacity(opacity: animation.value, child: child),
        );
      },
    );
  }

  Future<void> getNotificationCount() async {
    await executeApi(
      action: () async {
        final data = await _notificationRepo.notificationCount();
        notificationCount = data.count;
      },
    );
  }

  @override
  void onInit() async {
    scrollController.addListener(() async {
      if (orderProcessValue == OrderingProcess.receive &&
          scrollController.offset >=
              scrollController.position.maxScrollExtent - 100 &&
          branchesPage <= branchesMeta.totalPages &&
          !loadingBranchesPagination) {
        await getBranches(isPaginate: true);
      }
    });
    await refreshHome();
    getAppDialog();
    getAppIcon();
    super.onInit();
  }

  @override
  void onClose() {
    scrollController.dispose();
    _currentSliderIndex.close();
    _orderProcessValue.close();
    _loadingMostSelles.close();
    _mostSelles.close();
    _errorMostSelles.close();
    _loadingCategories.close();
    _categories.close();
    _errorCategories.close();
    _loadingBranches.close();
    _loadingBranchesPagination.close();
    _branches.close();
    _errorBranches.close();
    _loadingSlider.close();
    _sliders.close();
    _errorSlider.close();
    _loadingProgressPoint.close();
    _progress.close();
    _notificationCount.close();
    super.onClose();
  }
}
