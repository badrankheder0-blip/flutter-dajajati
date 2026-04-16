import 'package:dajajati/features/home/data/enum/coupon_status.dart';
import 'package:dajajati/features/home/data/models/point_store_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'my_codes_model.g.dart';

@JsonSerializable()
class MyCodesModel {
  final int? id;
  final String? code;
  final CouponStatus? status;
  final int? remainingUses;
  final PointStoreModel? reward;

  MyCodesModel({
    this.id,
    this.code,
    this.status,
    this.remainingUses,
    this.reward,
  });

  factory MyCodesModel.fromJson(Map<String, dynamic> json) =>
      _$MyCodesModelFromJson(json);

  Map<String, dynamic> toJson() => _$MyCodesModelToJson(this);
}
