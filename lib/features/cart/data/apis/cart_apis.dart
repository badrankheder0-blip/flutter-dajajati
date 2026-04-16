import 'package:dajajati/app/core/http/end_points.dart';
import 'package:dajajati/features/cart/data/models/cart_model.dart';
import 'package:dajajati/features/cart/data/models/cart_upsell_model.dart';
import 'package:dajajati/features/cart/data/models/check_coupon_model.dart';
import 'package:dajajati/features/cart/data/models/delivery_cost_model.dart';
import 'package:dajajati/features/cart/data/models/validate_cart_model.dart';
import 'package:dajajati/features/cart/data/params/create_order_params.dart';
import 'package:dajajati/features/cart/data/params/get_delivery_cost_params.dart';
import 'package:dajajati/features/cart/data/params/validate_cart_params.dart';
import 'package:dajajati/features/cart/data/params/add_item_to_cart_params.dart';
import 'package:dajajati/features/cart/data/params/update_item_in_cart_params.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'cart_apis.g.dart';

@RestApi()
abstract class CartApis {
  factory CartApis(Dio dio, {String baseUrl}) = _CartApis;

  @GET(EndPoints.deliveryCost)
  Future<DeliveryCostModel?> getDeliveryCost({
    @Queries() required GetDeliveryCostParams params,
  });

  @POST(EndPoints.createOrder)
  Future<void> createOrder({@Body() required CreateOrderParams params});

  @GET(EndPoints.upsellProducts)
  Future<List<CartUpsellModel>?> getUpsellProducts();

  @POST(EndPoints.validateCard)
  Future<ValidateCartModel?> validateCard({
    @Body() required ValidateCartParams params,
  });

  @GET(EndPoints.checkCoupon)
  Future<CheckCouponModel?> checkCoupon({@Path('code') required String params});

  @GET(EndPoints.cart)
  Future<CartModel?> getCart();

  @POST(EndPoints.addItemToCart)
  Future<CartModel?> addItemToCart({
    @Body() required AddItemToCartParams params,
  });

  @PATCH(EndPoints.updateItemInCart)
  Future<CartModel?> updateItemInCart({
    @Path('id') required String id,
    @Body() required UpdateItemInCartParams params,
  });

  @DELETE(EndPoints.updateItemInCart)
  Future<CartModel?> deleteItemInCart({@Path('id') required String id});
}
