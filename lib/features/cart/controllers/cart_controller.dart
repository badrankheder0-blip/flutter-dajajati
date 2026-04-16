import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/cart/data/mapper/cart_mapper.dart';
import 'package:dajajati/features/cart/data/models/cart_model.dart';
import 'package:dajajati/features/cart/data/params/add_item_to_cart_params.dart';
import 'package:dajajati/features/cart/data/params/update_item_in_cart_params.dart';
import 'package:dajajati/features/cart/domain/entities/cart_entity.dart';
import 'package:dajajati/features/cart/domain/repository/cart_repository.dart';
import 'package:dajajati/features/cart/ui/widgets/cart_widgets/change_branch_dialog.dart';
import 'package:dajajati/features/home/controllers/home_controller.dart';
import 'package:dajajati/features/home/data/enum/ordering_process.dart';
import 'package:dajajati/features/home/domain/entities/branch_entity.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:get/get.dart';

class CartController extends GetxController with ApiHelperMixin {
  final _cartRepo = Get.find<CartRepository>();

  final RxList<CartItemEntity> _products = <CartItemEntity>[].obs;
  final Rxn<BranchEntity> _selectedBranch = Rxn<BranchEntity>();
  final RxBool _loadingCart = false.obs;
  final Rx<CartEntity> _cart = CartModel().toDomain().obs;
  final Rxn<ApiErrorType> _errorCart = Rxn<ApiErrorType>();

  BranchEntity? get selectedBranch => _selectedBranch.value;

  List<CartItemEntity> get products => _products;

  bool get loadingCart => _loadingCart.value;

  CartEntity get cart => _cart.value;

  ApiErrorType? get errorCart => _errorCart.value;

  set products(List<CartItemEntity> value) => _products.value = value;

  set selectedBranch(BranchEntity? value) => _selectedBranch.value = value;

  set loadingCart(bool value) => _loadingCart.value = value;

  set cart(CartEntity value) => _cart.value = value;

  set errorCart(ApiErrorType? value) => _errorCart.value = value;

  Future<bool> addProductToCart(
    AddItemToCartParams product, {
    BranchEntity? branch,
  }) async {
    final homeController = Get.find<HomeController>();
    if (homeController.orderProcessValue == OrderingProcess.receive) {
      if (_selectedBranch.value == null) {
        selectedBranch = branch;
        final result = await addItemToCart(product);
        return result;
      } else if (selectedBranch!.id != branch?.id) {
        final result = await Get.dialog(
          ChangeBranchDialog(
            onTapConfirm: () async {
              await clearAllCart();
              selectedBranch = branch;
              final result = await addItemToCart(product);
              Get.back(result: result);
            },
          ),
        );
        if (result == false) return false;
        return true;
      } else {
        final result = await addItemToCart(product);
        return result;
      }
    } else {
      final result = await addItemToCart(product);
      return result;
    }
  }

  void onTapIncrease(int index) {
    updateItemInCart(
      UpdateItemInCartParams(quantity: _products[index].quantity + 1),
      _products[index].id.toString(),
    );
  }

  void onTapDecrease(int index) {
    if (_products[index].quantity > 1) {
      updateItemInCart(
        UpdateItemInCartParams(quantity: _products[index].quantity - 1),
        _products[index].id.toString(),
      );
    } else {
      deleteItemFromCard(_products[index].id.toString());
    }
  }

  Future<bool> addItemToCart(AddItemToCartParams params) async {
    if (loadingCart) return false;
    return await executeApi(
      action: () async {
        loadingCart = true;
        cart = await _cartRepo.addItemToCart(params: params);
        products = cart.items;
        return true;
      },
      errorHandler: (error) {
        showErrorSnackBar(error.message ?? '');
        return false;
      },
      after: () => loadingCart = false,
    );
  }

  Future<void> getCart() async {
    if (loadingCart) return;
    await executeApi(
      action: () async {
        loadingCart = true;
        errorCart = null;
        cart = await _cartRepo.getCart();
        products = cart.items;
      },
      errorHandler: (error) => errorCart = error.type,
      after: () => loadingCart = false,
    );
  }

  Future<void> updateItemInCart(
    UpdateItemInCartParams params,
    String id,
  ) async {
    if (loadingCart) return;
    await executeApi(
      action: () async {
        loadingCart = true;
        cart = await _cartRepo.updateItemInCart(params: params, id: id);
        products = cart.items;
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
      after: () => loadingCart = false,
    );
  }

  Future<void> deleteItemFromCard(String id) async {
    await executeApi(
      action: () async {
        loadingCart = true;
        cart = await _cartRepo.deleteItemInCart(id: id);
        products = cart.items;
        if (products.isEmpty) {
          selectedBranch = null;
        }
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
      after: () => loadingCart = false,
    );
  }

  num getTotal() {
    return num.tryParse(cart.totals.total) ?? 0;
  }

  Future<void> clearAllCart() async {
    for (var element in products) {
      await deleteItemFromCard(element.id.toString());
    }
  }

  @override
  void onInit() {
    getCart();
    super.onInit();
  }

  @override
  void onClose() {
    _products.close();
    _selectedBranch.close();
    _loadingCart.close();
    _cart.close();
    _errorCart.close();
    super.onClose();
  }
}
