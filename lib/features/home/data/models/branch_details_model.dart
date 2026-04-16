import 'package:dajajati/features/home/data/models/branch_model.dart';
import 'package:dajajati/features/home/data/models/category_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'branch_details_model.g.dart';

@JsonSerializable()
class BranchDetailsModel {
  final BranchModel? branch;
  final List<CategoryModel>? categories;

  BranchDetailsModel({this.branch, this.categories});

  factory BranchDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$BranchDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$BranchDetailsModelToJson(this);
}
