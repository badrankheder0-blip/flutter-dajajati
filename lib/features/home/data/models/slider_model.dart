import 'package:dajajati/features/notifications/data/enum/notification_type.dart';
import 'package:dajajati/features/notifications/data/models/notification_model.dart';
import 'package:json_annotation/json_annotation.dart';
part 'slider_model.g.dart';

@JsonSerializable()
class SliderModel {
  final int? id;
  final String? title;
  final String? subtitle;
  final String? mediaUrl;
  final String? link;
  final int? order;
  final NotificationType? type;
  final NotificationPaylodModel? data;

  SliderModel({
    this.id,
    this.title,
    this.subtitle,
    this.mediaUrl,
    this.link,
    this.order,
    this.type,
    this.data,
  });

  factory SliderModel.fromJson(Map<String, dynamic> json) =>
      _$SliderModelFromJson(json);

  Map<String, dynamic> toJson() => _$SliderModelToJson(this);
}
