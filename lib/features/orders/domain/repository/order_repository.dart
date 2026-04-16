import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/app/core/http/dio_client.dart';
import 'package:dajajati/features/orders/data/apis/order_apis.dart';
import 'package:dajajati/features/orders/data/mapper/order_mapper.dart';
import 'package:dajajati/features/orders/data/params/get_orders_params.dart';
import 'package:dajajati/features/orders/data/params/rate_order_params.dart';
import 'package:dajajati/features/orders/domain/entities/cancel_reasone_entity.dart';
import 'package:dajajati/features/orders/domain/entities/delivery_location_entity.dart';
import 'package:dajajati/features/orders/domain/entities/order_entity.dart';
import 'package:dajajati/features/orders/domain/entities/reorder_check_entity.dart';
import 'package:dajajati/features/shared/data/mapper/base_pagination_mapper.dart';
import 'package:dajajati/features/shared/domain/entities/base_pagination_entity.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

abstract class OrderRepository {
  Future<BasePaginationEntity<List<OrderEntity>>> getOrders({
    required GetOrdersParams params,
  });

  Future<OrderEntity> getOrderByID({required int params});

  Future<void> cancelOrder({required int params, String? reason});

  Future<OrderEntity> reorder({required int params});

  Future<void> rateOrder({
    required RateOrderParams params,
    required int orderId,
  });

  Future<List<CancelReasoneEntity>> getCancelReasone();

  Future<ReorderCheckEntity> checkOrderBeforeReorder({required int id});

  Future<List<LatLng>> getRoutePoints({
    required LatLng origin,
    required LatLng destination,
  });

  Future<DeliveryLocationEntity> getDeliveryLocation({required int id});
}

class OrderRepositoryImpl extends OrderRepository {
  final _orderApis = Get.find<OrderApis>();

  @override
  Future<BasePaginationEntity<List<OrderEntity>>> getOrders({
    required GetOrdersParams params,
  }) async {
    return await handleRepoData(() async {
      final response = await _orderApis.getOrders(params: params);
      return response.toDomain(
        (data) => data.map((e) => e.toDomain()).toList(),
        [],
      );
    });
  }

  @override
  Future<OrderEntity> getOrderByID({required int params}) async {
    return await handleRepoData(() async {
      final response = await _orderApis.getOrderByID(params: params);
      return response.toDomain();
    });
  }

  @override
  Future<void> cancelOrder({required int params, String? reason}) async {
    return await handleRepoData(() async {
      await _orderApis.cancelOrder(params: params, reason: reason);
    });
  }

  @override
  Future<OrderEntity> reorder({required int params}) async {
    return await handleRepoData(() async {
      final response = await _orderApis.reorder(params: params);
      return response.toDomain();
    });
  }

  @override
  Future<void> rateOrder({
    required RateOrderParams params,
    required int orderId,
  }) async {
    return await handleRepoData(() async {
      await _orderApis.rateOrder(params: params, orderId: orderId);
    });
  }

  @override
  Future<List<CancelReasoneEntity>> getCancelReasone() async {
    return await handleRepoData(() async {
      final response = await _orderApis.getCancelReasone();
      return response?.map((e) => e.toDomain()).toList() ?? [];
    });
  }

  @override
  Future<ReorderCheckEntity> checkOrderBeforeReorder({required int id}) async {
    return await handleRepoData(() async {
      final response = await _orderApis.checkOrderBeforeReorder(id: id);
      return response.toDomain();
    });
  }

  @override
  Future<DeliveryLocationEntity> getDeliveryLocation({required int id}) async {
    return await handleRepoData(() async {
      final response = await _orderApis.getDeliveryLocation(id: id);
      return response.toDomain();
    });
  }

  @override
  Future<List<LatLng>> getRoutePoints({
    required LatLng origin,
    required LatLng destination,
  }) async {
    const apiKey = 'AIzaSyCmpQqVhPi4iNiOFqvF9qjBu_srStbDz9Q';

    final url =
        'https://maps.googleapis.com/maps/api/directions/json?'
        'origin=${origin.latitude},${origin.longitude}'
        '&destination=${destination.latitude},${destination.longitude}'
        '&key=$apiKey';

    final dio = Get.find<DioClient>().getInstance();

    final response = await dio.get(url);
    final data = response.data;

    if (data['routes'].isEmpty) return [];

    final points = data['routes'][0]['overview_polyline']['points'];

    return _decodePolyline(points);
  }

  List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> poly = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);

      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);

      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      poly.add(LatLng(lat / 1E5, lng / 1E5));
    }

    return poly;
  }
}
