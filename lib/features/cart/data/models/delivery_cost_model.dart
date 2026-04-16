import 'package:json_annotation/json_annotation.dart';

part 'delivery_cost_model.g.dart';

@JsonSerializable()
class DeliveryCostModel {
  final bool? inZone;
  final int? branchId;
  final String? branchName;
  final int? zoneId;
  final String? zoneName;
  final num? deliveryFee;
  final num? estimatedDeliveryTimeMinutes;
  final num? distanceKm;
  final String? message;

  DeliveryCostModel({
    this.inZone,
    this.branchId,
    this.branchName,
    this.zoneId,
    this.zoneName,
    this.deliveryFee,
    this.estimatedDeliveryTimeMinutes,
    this.distanceKm,
    this.message,
  });

  factory DeliveryCostModel.fromJson(Map<String, dynamic> json) =>
      _$DeliveryCostModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryCostModelToJson(this);
}
