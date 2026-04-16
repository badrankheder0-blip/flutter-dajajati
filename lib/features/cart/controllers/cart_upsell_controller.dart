import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:dajajati/features/cart/data/params/add_item_to_cart_params.dart';
import 'package:dajajati/features/cart/domain/entities/cart_upsell_entity.dart';
import 'package:dajajati/features/cart/domain/repository/cart_repository.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:get/get.dart';

class CartUpsellController extends GetxController with ApiHelperMixin {
  final _cartRepo = Get.find<CartRepository>();
  final _cartController = Get.find<CartController>();

  final RxBool _loadingUpsell = false.obs;
  final RxList<CartUpsellEntity> _upsellProducts = <CartUpsellEntity>[].obs;
  final Rxn<ApiErrorType> _errorUpsell = Rxn<ApiErrorType>();

  bool get loadingUpsell => _loadingUpsell.value;

  List<CartUpsellEntity> get upsellProducts => _upsellProducts;

  ApiErrorType? get errorUpsell => _errorUpsell.value;

  set loadingUpsell(bool value) => _loadingUpsell.value = value;

  set upsellProducts(List<CartUpsellEntity> value) =>
      _upsellProducts.value = value;

  set errorUpsell(ApiErrorType? value) => _errorUpsell.value = value;

  Future<void> getUpsellProducts() async {
    await executeApi(
      action: () async {
        loadingUpsell = true;
        upsellProducts = await _cartRepo.getUpsellProducts();
      },
      after: () => loadingUpsell = false,
      errorHandler: (error) => errorUpsell = error.type,
    );
  }

  void onTapIncrease(int index) {
    _upsellProducts[index] = _upsellProducts[index].copyWith(
      virtualQuantity: (_upsellProducts[index].virtualQuantity + 1),
    );
  }

  void onTapDecrease(int index) {
    if (_upsellProducts[index].virtualQuantity > 0) {
      _upsellProducts[index] = _upsellProducts[index].copyWith(
        virtualQuantity: (_upsellProducts[index].virtualQuantity - 1),
      );
    }
  }

  Future<void> addProductsToCart() async {
    final list = upsellProducts
        .where((element) => element.virtualQuantity > 0)
        .toList();

    if (list.isNotEmpty) {
      await _cartController.addItemToCart(
        AddItemToCartParams(
          items: list
              .map(
                (e) => CartItemParams(
                  productId: e.productId,
                  quantity: e.virtualQuantity,
                ),
              )
              .toList(),
        ),
      );
    }
  }

  @override
  void onInit() {
    getUpsellProducts();
    super.onInit();
  }

  @override
  void onClose() {
    addProductsToCart();
    Get.toNamed(AppRoutes.checkoutRoute);
    _loadingUpsell.close();
    _upsellProducts.close();
    _errorUpsell.close();
    super.onClose();
  }
}
