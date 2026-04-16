import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:dajajati/features/home/data/mapper/home_mapper.dart';
import 'package:dajajati/features/home/data/models/branch_model.dart';
import 'package:dajajati/features/home/domain/entities/branch_entity.dart';
import 'package:dajajati/features/home/domain/entities/category_entity.dart';
import 'package:dajajati/features/home/domain/repository/home_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:anchor_scroll_controller/anchor_scroll_controller.dart';

class BranchController extends GetxController
    with GetTickerProviderStateMixin, ApiHelperMixin {
  late TabController tabController;
  late AnchorScrollController scrollController;
  final cartController = Get.find<CartController>();
  late int id;
  final _homeRepo = Get.find<HomeRepository>();

  final RxInt _currentIndex = 0.obs;
  final RxBool _loadingBranch = false.obs;
  final Rx<BranchEntity> _branch = BranchModel().toDomain().obs;
  final RxList<CategoryEntity> _categories = <CategoryEntity>[].obs;
  final Rxn<ApiErrorType> _branchError = Rxn<ApiErrorType>();

  int get currentIndex => _currentIndex.value;

  bool get loadingBranch => _loadingBranch.value;

  BranchEntity get branch => _branch.value;

  List<CategoryEntity> get categories => _categories;

  ApiErrorType? get branchError => _branchError.value;

  set loadingBranch(bool value) => _loadingBranch.value = value;

  set branch(BranchEntity value) => _branch.value = value;

  set categories(List<CategoryEntity> value) => _categories.value = value;

  set branchError(ApiErrorType? value) => _branchError.value = value;

  set currentIndex(int value) => _currentIndex.value = value;

  void onChangedIndex(int index) {
    currentIndex = index;
    scrollToIndex(index);
  }

  void animateToIndex(int index) {
    currentIndex = index;
    tabController.animateTo(
      index,
      duration: const Duration(milliseconds: 200),
      curve: Curves.linear,
    );
  }

  void scrollToIndex(int index) async {
    scrollController.scrollToIndex(
      index: index,
      curve: Curves.linear,
      scrollSpeed: 2,
    );
  }

  Future<void> getBranchDetails() async {
    await executeApi(
      action: () async {
        loadingBranch = true;
        final data = await _homeRepo.getBranchDetails(params: id);
        branch = data.branch;
        categories = data.categories;
        tabController = TabController(length: categories.length, vsync: this);
      },
      errorHandler: (error) => branchError = error.type,
      after: () => loadingBranch = false,
    );
  }

  @override
  void onInit() {
    id = Get.arguments;
    getBranchDetails();
    scrollController = AnchorScrollController(
      onIndexChanged: (index, userScroll) => animateToIndex(index),
    );
    super.onInit();
  }

  @override
  void onClose() {
    tabController.dispose();
    scrollController.dispose();
    _currentIndex.close();
    _loadingBranch.close();
    _branch.close();
    _categories.close();
    _branchError.close();
    super.onClose();
  }
}
