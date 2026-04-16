import 'package:json_annotation/json_annotation.dart';

part 'app_icon_model.g.dart';

@JsonSerializable()
class AppIconModel {
  final int? id;
  final String? name;
  final String? iconUrl;

  AppIconModel({this.id, this.name, this.iconUrl});

  factory AppIconModel.fromJson(Map<String, dynamic> json) =>
      _$AppIconModelFromJson(json);

  Map<String, dynamic> toJson() => _$AppIconModelToJson(this);
}
