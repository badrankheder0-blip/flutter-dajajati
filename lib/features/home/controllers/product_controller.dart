import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:dajajati/features/cart/data/params/add_item_to_cart_params.dart';
import 'package:dajajati/features/home/controllers/branch_controller.dart';
import 'package:dajajati/features/home/controllers/home_controller.dart';
import 'package:dajajati/features/home/data/enum/branch_status.dart';
import 'package:dajajati/features/home/data/enum/ordering_process.dart';
import 'package:dajajati/features/home/data/enum/product_status.dart';
import 'package:dajajati/features/home/data/mapper/home_mapper.dart';
import 'package:dajajati/features/home/data/models/product_model.dart';
import 'package:dajajati/features/home/domain/entities/branch_entity.dart';
import 'package:dajajati/features/home/domain/entities/product_entity.dart';
import 'package:dajajati/features/home/domain/repository/home_repository.dart';
import 'package:dajajati/features/offers/data/enum/offer_type.dart';
import 'package:dajajati/features/offers/data/mapper/offers_mapper.dart';
import 'package:dajajati/features/offers/data/models/offer_model.dart';
import 'package:dajajati/features/offers/domain/entities/offer_entity.dart';
import 'package:dajajati/features/offers/domain/repository/offers_repository.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/success_snack_bar.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductController extends GetxController with ApiHelperMixin {
  late int id;
  bool isOffer = false;
  final _homeRepo = Get.find<HomeRepository>();
  final _offersRepo = Get.find<OffersRepository>();
  final _homeController = Get.find<HomeController>();
  final cartController = Get.find<CartController>();
  final noteController = TextEditingController();

  final RxBool _loadingProduct = false.obs;
  final Rx<ProductEntity> _product = ProductModel().toDomain().obs;
  final Rx<OfferEntity> _offer = OfferModel().toDomain().obs;
  final Rxn<ApiErrorType> _errorProduct = Rxn<ApiErrorType>();
  final RxMap<ProductOptionEntity, List<ChoicesEntity>> _selectedOptions =
      <ProductOptionEntity, List<ChoicesEntity>>{}.obs;
  final RxInt _productQty = 1.obs;

  bool get loadingProduct => _loadingProduct.value;

  ProductEntity get product => _product.value;

  OfferEntity get offer => _offer.value;

  ApiErrorType? get errorProduct => _errorProduct.value;

  Map<ProductOptionEntity, List<ChoicesEntity>> get selectedOptions =>
      _selectedOptions;

  int get productQty => _productQty.value;

  set loadingProduct(bool value) => _loadingProduct.value = value;

  set product(ProductEntity value) => _product.value = value;

  set offer(OfferEntity value) => _offer.value = value;

  set errorProduct(ApiErrorType? value) => _errorProduct.value = value;

  set selectedOptions(Map<ProductOptionEntity, List<ChoicesEntity>> value) =>
      _selectedOptions.value = value;

  set productQty(int value) => _productQty.value = value;

  void toggleSelectedOption({
    required ProductOptionEntity option,
    required ChoicesEntity choice,
  }) {
    if (selectedOptions[option] == null) {
      selectedOptions[option] = [];
    }
    if (option.multiple) {
      if (selectedOptions[option]!.any((element) => element.id == choice.id)) {
        selectedOptions[option]!.removeWhere(
          (element) => element.id == choice.id,
        );
      } else {
        selectedOptions[option]!.add(choice);
      }
    } else {
      if (selectedOptions[option]!.any((element) => element.id == choice.id)) {
        selectedOptions[option]!.removeWhere(
          (element) => element.id == choice.id,
        );
      } else {
        selectedOptions[option] = [choice];
      }
    }
    _selectedOptions.refresh();
  }

  Future<void> getProduct() async {
    await executeApi(
      action: () async {
        loadingProduct = true;
        errorProduct = null;
        product = await _homeRepo.getProductById(params: id);
      },
      errorHandler: (error) => errorProduct = error.type,
      after: () => loadingProduct = false,
    );
  }

  void onTapDecrease() {
    if(!isOffer && product.status == ProductStatus.inActive) return;
    if (productQty > 1) productQty--;
  }

  void onTapIncrease() {
    if(!isOffer && product.status == ProductStatus.inActive) return;
    productQty++;
  }

  Future<void> addProductToCart() async {
    if(!isOffer && product.status == ProductStatus.inActive) return;
    if (!hasSelectedAllRequiredOptions()) {
      showErrorSnackBar(AppStrings.pleaseSelectAllRequiredOptions.tr);
      return;
    }

    final branch = _resolveBranch();
    final items = _buildCartItems();
    if (items.isEmpty) return;

    if (branch != null &&
        _homeController.orderProcessValue == OrderingProcess.receive) {
      if (branch.status == BranchStatus.closed ||
          branch.status == BranchStatus.highPressure ||
          branch.status == BranchStatus.mediumPressure) {
        Get.dialog(const ClosedBranchDialog());
        return;
      }
      final success = await cartController.addProductToCart(
        AddItemToCartParams(items: items),
        branch: branch,
      );
      if (success) {
        Get.until((route) => Get.currentRoute != AppRoutes.productRoute);
        showSuccessSnackBar(AppStrings.addedToCartSuccessfully.tr);
      }
    } else {
      final success = await cartController.addProductToCart(
        AddItemToCartParams(items: items),
      );

      if (success) {
        Get.until((route) => Get.currentRoute != AppRoutes.productRoute);
        showSuccessSnackBar(AppStrings.addedToCartSuccessfully.tr);
      }
    }
  }

  List<CartItemParams> _buildCartItems() {
    final options = _buildSelectedOptions();

    if (isOffer) {
      return offer.productIds.map((id) {
        return CartItemParams(
          productId: id,
          quantity: _calculateOfferItemQuantity(),
          selectedOptions: options,
          offerContext: OfferContextParams(offerId: offer.id),
        );
      }).toList();
    }

    if (product.status == ProductStatus.inActive) {
      showErrorSnackBar(AppStrings.thisProductIsCurrentlyUnavailable.tr);
      return [];
    }
    return [
      CartItemParams(
        productId: product.id,
        quantity: productQty,
        selectedOptions: options,
      ),
    ];
  }

  int _calculateOfferItemQuantity() {
    switch (offer.type) {
      case OfferType.buyXGetY:
        return (offer.buyQuantity + offer.getQuantity) * productQty;
      case OfferType.bundle:
        return offer.buyQuantity * productQty;
      default:
        return productQty;
    }
  }

  List<SelectedOptionParams> _buildSelectedOptions() {
    return selectedOptions.entries
        .map(
          (e) => SelectedOptionParams(
            optionId: e.key.id,
            choiceIds: e.value.map((c) => c.id).toList(),
          ),
        )
        .toList();
  }

  BranchEntity? _resolveBranch() {

    if(isOffer && cartController.selectedBranch != null) {
      return cartController.selectedBranch;
    }

    if (Get.isRegistered<BranchController>()) {
      return Get.find<BranchController>().branch;
    }

    if (_homeController.branches.isEmpty) {
      return null;
    }

    final branch = _homeController.branches.first;

    return _homeController.orderProcessValue == OrderingProcess.delivery
        ? null
        : branch;
  }

  bool hasSelectedAllRequiredOptions() => product.productOptions
      .where((option) => option.required)
      .every(
        (requiredOption) => selectedOptions[requiredOption]?.isNotEmpty == true,
      );

  Future<void> getOfferById() async {
    await executeApi(
      action: () async {
        loadingProduct = true;
        errorProduct = null;
        final data = await _offersRepo.getOfferByID(id);
        offer = data;
        product = ProductModel(
          id: data.id,
          name: data.name,
          description: data.description,
          imageUrl: data.sliderImage,
          isOffer: true,
          productId: data.productIds,
          oldPrice: data.priceBefore,
          price: data.priceAfter,
        ).toDomain();
      },
      errorHandler: (error) => errorProduct = error.type,
      after: () => loadingProduct = false,
    );
  }

  @override
  void onInit() {
    id = Get.arguments?['id'] ?? 0;
    isOffer = Get.arguments?['isOffer'] ?? false;
    if (isOffer) {
      getOfferById();
    } else {
      getProduct();
    }
    super.onInit();
  }

  @override
  void onClose() {
    noteController.dispose();
    _loadingProduct.close();
    _product.close();
    _offer.close();
    _errorProduct.close();
    _selectedOptions.close();
    _productQty.close();
    super.onClose();
  }
}

class ClosedBranchDialog extends StatelessWidget {
  const ClosedBranchDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Stack(
        children: [
          Padding(
            padding: const .symmetric(horizontal: 24, vertical: 24),
            child: Column(
              mainAxisSize: .min,
              spacing: 14,
              children: [
                Text(
                  AppStrings.closedBranchDescription.tr,
                  textAlign: .center,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w500,
                    fontSize: FontSize.s16,
                  ),
                ),
                ElevatedButton(
                  onPressed: () => Get.back(),
                  child: Text(AppStrings.ok.tr),
                ),
              ],
            ),
          ),
          PositionedDirectional(
            top: 0,
            start: -5,
            child: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Get.back(result: false),
            ),
          ),
        ],
      ),
    );
  }
}
