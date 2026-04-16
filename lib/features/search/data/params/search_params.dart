import 'package:json_annotation/json_annotation.dart';

part 'search_params.g.dart';

@JsonSerializable(includeIfNull: false)
class SearchParams {
  final int? page;
  final int? size;
  final String? q;
  final int? categoryId;
  final int? branchId;

  SearchParams({this.page, this.size, this.q, this.categoryId, this.branchId});

  factory SearchParams.fromJson(Map<String, dynamic> json) =>
      _$SearchParamsFromJson(json);

  Map<String, dynamic> toJson() => _$SearchParamsToJson(this);
}
