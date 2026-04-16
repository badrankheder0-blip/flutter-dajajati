import 'package:dajajati/app/core/http/end_points.dart';
import 'package:dajajati/features/orders/data/models/cancel_reasone_model.dart';
import 'package:dajajati/features/orders/data/models/delivery_location_model.dart';
import 'package:dajajati/features/orders/data/models/order_model.dart';
import 'package:dajajati/features/orders/data/models/reorder_check_model.dart';
import 'package:dajajati/features/orders/data/params/get_orders_params.dart';
import 'package:dajajati/features/orders/data/params/rate_order_params.dart';
import 'package:dajajati/features/shared/data/models/base_pagination_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'order_apis.g.dart';

@RestApi()
abstract class OrderApis {
  factory OrderApis(Dio dio, {String baseUrl}) = _OrderApis;

  @GET(EndPoints.orders)
  Future<BasePaginationModel<List<OrderModel>>> getOrders({
    @Queries() required GetOrdersParams params,
  });

  @GET(EndPoints.orderByID)
  Future<OrderModel?> getOrderByID({@Path('id') required int params});

  @DELETE(EndPoints.orderByID)
  Future<void> cancelOrder({
    @Path('id') required int params,
    @Field('reason') String? reason,
  });

  @POST(EndPoints.reorder)
  Future<OrderModel?> reorder({@Path('orderId') required int params});

  @POST(EndPoints.rateOrder)
  Future<void> rateOrder({
    @Body() required RateOrderParams params,
    @Query('orderId') required int orderId,
  });

  @GET(EndPoints.cancelReasons)
  Future<List<CancelReasoneModel>?> getCancelReasone();

  @GET(EndPoints.checkOrder)
  Future<ReorderCheckModel?> checkOrderBeforeReorder({
    @Path('orderId') required int id,
  });

  @GET(EndPoints.deliveryLocation)
  Future<DeliveryLocationModel?> getDeliveryLocation({
    @Path('id') required int id,
  });
}
