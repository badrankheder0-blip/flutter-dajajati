import 'package:dajajati/features/home/data/enum/branch_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'branch_model.g.dart';

@JsonSerializable()
class BranchModel {
  final int? id;
  final String? name;
  final String? address;
  final String? location;
  final String? image;
  final String? latitude;
  final String? longitude;
  final String? phone;
  final bool? isCongested;
  final num? congestionExtraMinutes;
  final bool? isOpen;
  final String? imageUrl;
  final BranchStatus? status;

  BranchModel({
    this.id,
    this.name,
    this.address,
    this.location,
    this.image,
    this.latitude,
    this.longitude,
    this.phone,
    this.isCongested,
    this.congestionExtraMinutes,
    this.isOpen,
    this.imageUrl,
    this.status,
  });

  factory BranchModel.fromJson(Map<String, dynamic> json) =>
      _$BranchModelFromJson(json);

  Map<String, dynamic> toJson() => _$BranchModelToJson(this);
}
