import 'package:dajajati/features/orders/data/enum/reorder_check_reason.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reorder_check_model.g.dart';

@JsonSerializable()
class ReorderCheckModel {
  final List<UnavailableItemsModel>? unavailableItems;
  final String? message;

  ReorderCheckModel({this.unavailableItems, this.message});

  factory ReorderCheckModel.fromJson(Map<String, dynamic> json) =>
      _$ReorderCheckModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReorderCheckModelToJson(this);
}

@JsonSerializable()
class UnavailableItemsModel {
  final int? id;
  final ReorderCheckReason? reason;
  final String? productName;
  final String? productImageUrl;

  UnavailableItemsModel({
    this.id,
    this.reason,
    this.productName,
    this.productImageUrl,
  });

  factory UnavailableItemsModel.fromJson(Map<String, dynamic> json) =>
      _$UnavailableItemsModelFromJson(json);

  Map<String, dynamic> toJson() => _$UnavailableItemsModelToJson(this);
}
