import 'package:json_annotation/json_annotation.dart';

part 'get_delivery_cost_params.g.dart';

@JsonSerializable(includeIfNull: false)
class GetDeliveryCostParams {
  final String? lng;
  final String? lat;
  final int addressId;

  GetDeliveryCostParams({this.lng, this.lat, required this.addressId});

  factory GetDeliveryCostParams.fromJson(Map<String, dynamic> json) =>
      _$GetDeliveryCostParamsFromJson(json);

  Map<String, dynamic> toJson() => _$GetDeliveryCostParamsToJson(this);
}
