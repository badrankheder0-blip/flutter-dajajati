import 'package:json_annotation/json_annotation.dart';

part 'delivery_location_model.g.dart';

@JsonSerializable()
class DeliveryLocationModel {
  final num? latitude;
  final num? longitude;
  final num? accuracy;

  DeliveryLocationModel({this.latitude, this.longitude, this.accuracy});

  factory DeliveryLocationModel.fromJson(Map<String, dynamic> json) =>
      _$DeliveryLocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryLocationModelToJson(this);
}
