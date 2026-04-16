import 'package:dajajati/features/orders/data/enum/order_status_group.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_orders_params.g.dart';

@JsonSerializable()
class GetOrdersParams {
  final int page;
  final int size;
  final OrderStatusGroup statusGroup;

  GetOrdersParams({
    required this.page,
    required this.size,
    required this.statusGroup,
  });

  factory GetOrdersParams.fromJson(Map<String, dynamic> json) =>
      _$GetOrdersParamsFromJson(json);

  Map<String, dynamic> toJson() => _$GetOrdersParamsToJson(this);
}
