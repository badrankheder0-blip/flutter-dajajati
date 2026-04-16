import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/features/cart/data/apis/cart_apis.dart';
import 'package:dajajati/features/cart/data/mapper/cart_mapper.dart';
import 'package:dajajati/features/cart/data/params/create_order_params.dart';
import 'package:dajajati/features/cart/data/params/get_delivery_cost_params.dart';
import 'package:dajajati/features/cart/data/params/validate_cart_params.dart';
import 'package:dajajati/features/cart/domain/entities/cart_upsell_entity.dart';
import 'package:dajajati/features/cart/domain/entities/check_coupon_entity.dart';
import 'package:dajajati/features/cart/domain/entities/delivery_cost_entity.dart';
import 'package:dajajati/features/cart/domain/entities/validate_cart_entity.dart';
import 'package:dajajati/features/cart/domain/entities/cart_entity.dart';
import 'package:dajajati/features/cart/data/params/add_item_to_cart_params.dart';
import 'package:dajajati/features/cart/data/params/update_item_in_cart_params.dart';
import 'package:get/get.dart';

abstract class CartRepository {
  Future<DeliveryCostEntity> getDeliveryCost({
    required GetDeliveryCostParams params,
  });

  Future<void> createOrder({required CreateOrderParams params});

  Future<List<CartUpsellEntity>> getUpsellProducts();

  Future<ValidateCartEntity> validateCard({required ValidateCartParams params});

  Future<CheckCouponEntity> checkCoupon({required String params});

  Future<CartEntity> getCart();

  Future<CartEntity> addItemToCart({required AddItemToCartParams params});

  Future<CartEntity> updateItemInCart({
    required String id,
    required UpdateItemInCartParams params,
  });

  Future<CartEntity> deleteItemInCart({required String id});
}

class CartRepositoryImpl extends CartRepository {
  final _cartApis = Get.find<CartApis>();

  @override
  Future<DeliveryCostEntity> getDeliveryCost({
    required GetDeliveryCostParams params,
  }) async {
    return await handleRepoData(() async {
      final response = await _cartApis.getDeliveryCost(params: params);
      return response.toDomain();
    });
  }

  @override
  Future<void> createOrder({required CreateOrderParams params}) async {
    return await handleRepoData(() async {
      await _cartApis.createOrder(params: params);
    });
  }

  @override
  Future<List<CartUpsellEntity>> getUpsellProducts() async {
    return await handleRepoData(() async {
      final response = await _cartApis.getUpsellProducts();
      return response?.map((e) => e.toDomain()).toList() ?? [];
    });
  }

  @override
  Future<ValidateCartEntity> validateCard({
    required ValidateCartParams params,
  }) async {
    return await handleRepoData(() async {
      final response = await _cartApis.validateCard(params: params);
      return response.toDomain();
    });
  }

  @override
  Future<CheckCouponEntity> checkCoupon({required String params}) async {
    return await handleRepoData(() async {
      final response = await _cartApis.checkCoupon(params: params);
      return response.toDomain();
    });
  }

  @override
  Future<CartEntity> getCart() async {
    return await handleRepoData(() async {
      final response = await _cartApis.getCart();
      return response.toDomain();
    });
  }

  @override
  Future<CartEntity> addItemToCart({
    required AddItemToCartParams params,
  }) async {
    return await handleRepoData(() async {
      final response = await _cartApis.addItemToCart(params: params);
      return response.toDomain();
    });
  }

  @override
  Future<CartEntity> updateItemInCart({
    required String id,
    required UpdateItemInCartParams params,
  }) async {
    return await handleRepoData(() async {
      final response = await _cartApis.updateItemInCart(id: id, params: params);
      return response.toDomain();
    });
  }

  @override
  Future<CartEntity> deleteItemInCart({required String id}) async {
    return await handleRepoData(() async {
      final response = await _cartApis.deleteItemInCart(id: id);
      return response.toDomain();
    });
  }
}
