import 'package:json_annotation/json_annotation.dart';

part 'splash_model.g.dart';

@JsonSerializable()
class SplashModel {
  final int? id;
  final String? name;
  final String? mediaUrl;
  final String? mediaType;
  final String? link;
  final int? order;

  SplashModel({
    this.id,
    this.name,
    this.mediaUrl,
    this.mediaType,
    this.link,
    this.order,
  });

  factory SplashModel.fromJson(Map<String, dynamic> json) =>
      _$SplashModelFromJson(json);

  Map<String, dynamic> toJson() => _$SplashModelToJson(this);
}
