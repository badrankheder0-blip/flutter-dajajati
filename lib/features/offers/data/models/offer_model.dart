import 'package:json_annotation/json_annotation.dart';
import '../enum/offer_type.dart';

part 'offer_model.g.dart';

@JsonSerializable()
class OfferModel {
  final int? id;
  final OfferType? type;
  final String? name;
  final String? description;
  final String? sliderImage;
  final String? startDate;
  final String? endDate;
  final String? notificationText;
  final bool? active;
  final List<int>? productIds;
  final List<int>? categoryIds;
  final int? buyQuantity;
  final int? getQuantity;
  final List<int>? bundleProducts;
  final String? startTime;
  final String? endTime;
  final List<int>? daysOfWeek;
  final String? createdAt;
  final String? updatedAt;
  final num? priceBefore;
  final num? priceAfter;

  OfferModel({
    this.id,
    this.type,
    this.name,
    this.description,
    this.sliderImage,
    this.startDate,
    this.endDate,
    this.notificationText,
    this.active,
    this.productIds,
    this.categoryIds,
    this.buyQuantity,
    this.getQuantity,
    this.bundleProducts,
    this.startTime,
    this.endTime,
    this.daysOfWeek,
    this.createdAt,
    this.updatedAt,
    this.priceBefore,
    this.priceAfter,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) =>
      _$OfferModelFromJson(json);
  Map<String, dynamic> toJson() => _$OfferModelToJson(this);
}
