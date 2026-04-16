import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/profile/domain/entities/faqs_entity.dart';
import 'package:dajajati/features/profile/domain/entities/support_entity.dart';
import 'package:dajajati/features/profile/domain/repository/profile_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GetHelpController extends GetxController
    with GetSingleTickerProviderStateMixin, ApiHelperMixin {
  late TabController tabController;
  final _profileRepo = Get.find<ProfileRepository>();

  final RxBool _loadingFaqs = false.obs;
  final RxList<FaqsEntity> _faqs = <FaqsEntity>[].obs;
  final Rxn<ApiErrorType> _errorFaqs = Rxn<ApiErrorType>();
  final RxBool _loadingSupport = false.obs;
  final RxList<SupportEntity> _support = <SupportEntity>[].obs;
  final Rxn<ApiErrorType> _errorSupport = Rxn<ApiErrorType>();

  bool get loadingFaqs => _loadingFaqs.value;

  List<FaqsEntity> get faqs => _faqs;

  ApiErrorType? get errorFaqs => _errorFaqs.value;

  bool get loadingSupport => _loadingSupport.value;

  List<SupportEntity> get support => _support;

  ApiErrorType? get errorSupport => _errorSupport.value;

  set loadingFaqs(bool value) => _loadingFaqs.value = value;

  set faqs(List<FaqsEntity> value) => _faqs.value = value;

  set errorFaqs(ApiErrorType? value) => _errorFaqs.value = value;

  set loadingSupport(bool value) => _loadingSupport.value = value;

  set support(List<SupportEntity> value) => _support.value = value;

  set errorSupport(ApiErrorType? value) => _errorSupport.value = value;

  Future<void> getFaqs() async {
    await executeApi(
      action: () async {
        loadingFaqs = true;
        errorFaqs = null;
        faqs = await _profileRepo.getFaqs();
      },
      errorHandler: (error) => errorFaqs = error.type,
      after: () => loadingFaqs = false,
    );
  }

  Future<void> getSupport() async {
    await executeApi(
      action: () async {
        loadingSupport = true;
        errorSupport = null;
        support = await _profileRepo.getSupport();
      },
      errorHandler: (error) => errorSupport = error.type,
      after: () => loadingSupport = false,
    );
  }

  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);
    getFaqs();
    // getSupport();
    super.onInit();
  }
}
