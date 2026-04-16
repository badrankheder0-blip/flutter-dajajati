import 'package:json_annotation/json_annotation.dart';

part 'rate_order_params.g.dart';

@JsonSerializable(includeIfNull: false)
class RateOrderParams {
  final int? mealRating;
  final int? deliveryRating;
  final String? comment;

  RateOrderParams({this.mealRating, this.deliveryRating, this.comment});

  factory RateOrderParams.fromJson(Map<String, dynamic> json) =>
      _$RateOrderParamsFromJson(json);

  Map<String, dynamic> toJson() => _$RateOrderParamsToJson(this);
}
