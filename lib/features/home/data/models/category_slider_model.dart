import 'package:json_annotation/json_annotation.dart';

part 'category_slider_model.g.dart';

@JsonSerializable()
class CategorySliderModel {
  final int? id;
  final int? order;
  final MediaModel? media;

  CategorySliderModel({this.id, this.order, this.media});

  factory CategorySliderModel.fromJson(Map<String, dynamic> json) =>
      _$CategorySliderModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategorySliderModelToJson(this);
}

@JsonSerializable()
class MediaModel {
  final String? url;
  final String? usage;
  final String? key;

  MediaModel({this.url, this.usage, this.key});

  factory MediaModel.fromJson(Map<String, dynamic> json) =>
      _$MediaModelFromJson(json);

  Map<String, dynamic> toJson() => _$MediaModelToJson(this);
}
