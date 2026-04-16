import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/date_time_extension.dart';
import 'package:dajajati/features/address/controllers/my_address_controller.dart';
import 'package:dajajati/features/auth/controllers/auth_controller.dart';
import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:dajajati/features/cart/data/mapper/cart_mapper.dart';
import 'package:dajajati/features/cart/data/models/delivery_cost_model.dart';
import 'package:dajajati/features/cart/data/params/create_order_params.dart';
import 'package:dajajati/features/cart/data/params/get_delivery_cost_params.dart';
import 'package:dajajati/features/cart/data/params/validate_cart_params.dart';
import 'package:dajajati/features/cart/domain/entities/check_coupon_entity.dart';
import 'package:dajajati/features/cart/domain/entities/delivery_cost_entity.dart';
import 'package:dajajati/features/cart/domain/entities/validate_cart_entity.dart';
import 'package:dajajati/features/cart/domain/repository/cart_repository.dart';
import 'package:dajajati/features/cart/ui/widgets/checkout_widgets/item_not_available_dialog.dart';
import 'package:dajajati/features/home/controllers/home_controller.dart';
import 'package:dajajati/features/home/data/enum/coupon_type.dart';
import 'package:dajajati/features/home/data/enum/discount_type.dart';
import 'package:dajajati/features/home/data/enum/ordering_process.dart';
import 'package:dajajati/features/main/controllers/main_controller.dart';
import 'package:dajajati/features/profile/controllers/profile_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CheckoutController extends GetxController
    with GetSingleTickerProviderStateMixin, ApiHelperMixin {
  final _homeController = Get.find<HomeController>();
  final _mainController = Get.find<MainController>();
  final addressController = Get.find<MyAddressController>();
  final cartController = Get.find<CartController>();
  final couponController = TextEditingController();
  final dateController = TextEditingController();
  final timeController = TextEditingController();
  late final AnimationController animationController;
  final _cartRepo = Get.find<CartRepository>();

  final RxString _timeReceiptValue = AppStrings.atPresent.obs;
  final RxBool _startAnimation = false.obs;
  final RxString _dateValue = DateTime.now().formatForApi.obs;
  final RxString _timeValue = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    12,
    00,
    00,
  ).getTime.obs;
  final Rx<DeliveryCostEntity> _deliveryCost = DeliveryCostModel()
      .toDomain()
      .obs;
  final RxBool _loadingDeliveryCost = false.obs;
  final RxBool _loadingCreateOrder = false.obs;
  final RxBool _loadingCheckCoupon = false.obs;
  final Rxn<CheckCouponEntity> _selectedCoupon = Rxn<CheckCouponEntity>();
  final Rx<double> _couponValue = 0.0.obs;

  String get timeReceiptValue => _timeReceiptValue.value;

  bool get startAnimation => _startAnimation.value;

  String get dateValue => _dateValue.value;

  String get timeValue => _timeValue.value;

  DeliveryCostEntity get deliveryCost => _deliveryCost.value;

  bool get loadingDeliveryCost => _loadingDeliveryCost.value;

  bool get loadingCreateOrder => _loadingCreateOrder.value;

  bool get loadingCheckCoupon => _loadingCheckCoupon.value;

  CheckCouponEntity? get selectedCoupon => _selectedCoupon.value;

  double get couponValue => _couponValue.value;

  set timeReceiptValue(String value) => _timeReceiptValue.value = value;

  set startAnimation(bool value) => _startAnimation.value = value;

  set dateValue(String value) => _dateValue.value = value;

  set timeValue(String value) => _timeValue.value = value;

  set deliveryCost(DeliveryCostEntity value) => _deliveryCost.value = value;

  set loadingDeliveryCost(bool value) => _loadingDeliveryCost.value = value;

  set loadingCreateOrder(bool value) => _loadingCreateOrder.value = value;

  set loadingCheckCoupon(bool value) => _loadingCheckCoupon.value = value;

  set selectedCoupon(CheckCouponEntity? value) => _selectedCoupon.value = value;

  set couponValue(double value) => _couponValue.value = value;

  void onChangeTimeReceiptValue(String value) {
    timeReceiptValue = value;
  }

  bool isDelivery() {
    return _homeController.orderProcessValue == OrderingProcess.delivery;
  }

  Future<void> checkCoupon() async {
    if (couponController.text.isEmpty || loadingCheckCoupon) return;

    await executeApi(
      action: () async {
        loadingCheckCoupon = true;

        selectedCoupon = await _cartRepo.checkCoupon(
          params: couponController.text,
        );

        if (selectedCoupon == null) return;

        calculateCoupon();

        couponController.clear();
        startAnimation = true;
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
      after: () => loadingCheckCoupon = false,
    );
  }

  void calculateCoupon() {
    final baseAmount = _getCouponBaseAmount();
    final discount = _calculateDiscount(baseAmount);

    couponValue = discount;
  }

  num _getCouponBaseAmount() {
    if (selectedCoupon!.reward.appliesto == CouponType.deliveryFee) {
      return deliveryCost.deliveryFee;
    }

    return cartController.getTotal();
  }

  double _calculateDiscount(num baseAmount) {
    final reward = selectedCoupon!.reward;

    final discount = double.tryParse(reward.discountValue.toString()) ?? 0;

    if (reward.discountType == DiscountType.percentage) {
      final normalized = discount > 1 ? discount / 100 : discount;
      return baseAmount * normalized;
    }

    return discount;
  }

  void onApplyCoupon() async {
    checkCoupon();
  }

  void onClearCoupon() {
    selectedCoupon = null;
  }

  Future<void> checkAddress() async {
    if (addressController.selectdAddress.id == 0) return;
    await executeApi(
      action: () async {
        loadingDeliveryCost = true;
        final params = GetDeliveryCostParams(
          addressId: addressController.selectdAddress.id,
        );
        deliveryCost = await _cartRepo.getDeliveryCost(params: params);
        if (selectedCoupon != null) {
          calculateCoupon();
        }
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
      after: () => loadingDeliveryCost = false,
    );
  }

  num calculateFinalTotal() {
    return (cartController.getTotal() + deliveryCost.deliveryFee) - couponValue;
  }

  Future<void> createOrder() async {
    if (loadingCreateOrder) return;
    await executeApi(
      action: () async {
        loadingCreateOrder = true;
        final params = CreateOrderParams(
          userId: Get.find<AuthController>().user.id,
          cartId: cartController.cart.cartId,
          isPickup: !isDelivery(),
          addressId: isDelivery() ? addressController.selectdAddress.id : null,
          branchId: !isDelivery() ? cartController.selectedBranch?.id : null,
          pickupTime: timeReceiptValue != AppStrings.atPresent
              ? _updateDateTime()?.toIso8601String()
              : null,
          couponId: selectedCoupon?.reward.id,
        );
        if (isDelivery()) {
          final data = await validateCart();
          if (data != null) {
            if (data.isValid) {
              await _cartRepo.createOrder(params: params);
              cartController.products.clear();
              Get.offNamed(AppRoutes.successOrderRoute);
            } else {
              final result = await Get.dialog(
                ItemNotAvailableDialog(message: data.warnings.join('\n')),
              );
              if (result == true) {
                await _cartRepo.createOrder(params: params);
                cartController.products.clear();
                Get.offNamed(AppRoutes.successOrderRoute);
                Get.find<ProfileController>().getBalance();
              }
            }
          }
        } else {
          await _cartRepo.createOrder(params: params);
          cartController.products.clear();
          Get.offNamed(AppRoutes.successOrderRoute);
          Get.find<ProfileController>().getBalance();
          _mainController.getDoneOrders();
        }
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
      after: () => loadingCreateOrder = false,
    );
  }

  DateTime? _updateDateTime() {
    if (dateController.text.isEmpty || timeController.text.isEmpty) return null;

    final date = DateFormat('yyyy-MM-dd').parse(dateController.text);
    final time = DateFormat('HH:mm:ss').parse(timeController.text);

    final selectedDateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
      time.second,
    );

    return selectedDateTime;
  }

  Future<ValidateCartEntity?> validateCart() async {
    return await executeApi(
      action: () async {
        final data = await _cartRepo.validateCard(
          params: ValidateCartParams(
            productIds: cartController.products.map((e) => e.id).toList(),
          ),
        );
        return data;
      },
    );
  }

  @override
  void onInit() {
    animationController = AnimationController(vsync: this);

    animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        startAnimation = false;
        animationController.reset();
      }
    });

    dateController.addListener(() {
      dateValue = dateController.text;
    });

    timeController.addListener(() {
      final time = DateFormat('HH:mm:ss').parse(timeController.text);
      timeValue = time.getTime;
    });

    if (isDelivery()) {
      checkAddress();
    }

    super.onInit();
  }

  @override
  void onClose() {
    couponController.dispose();
    dateController.dispose();
    timeController.dispose();
    animationController.dispose();
    _timeReceiptValue.close();
    _startAnimation.close();
    _dateValue.close();
    _timeValue.close();
    _deliveryCost.close();
    _loadingDeliveryCost.close();
    _loadingCreateOrder.close();
    _loadingCheckCoupon.close();
    _selectedCoupon.close();
    _couponValue.close();
    super.onClose();
  }
}
