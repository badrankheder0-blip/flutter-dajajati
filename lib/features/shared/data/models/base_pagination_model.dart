import 'package:json_annotation/json_annotation.dart';

part 'base_pagination_model.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class BasePaginationModel<T> {
  final T? data;
  final MetaModel? meta;

  BasePaginationModel({this.data, this.meta});

  factory BasePaginationModel.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$BasePaginationModelFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJson) =>
      _$BasePaginationModelToJson(this, toJson);
}

@JsonSerializable()
class MetaModel {
  final int? total;
  final int? page;
  final int? size;
  final int? totalPages;

  MetaModel({this.total, this.page, this.size, this.totalPages});

  factory MetaModel.fromJson(Map<String, dynamic> json) =>
      _$MetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$MetaModelToJson(this);
}
