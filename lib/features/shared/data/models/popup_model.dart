import 'package:dajajati/features/notifications/data/enum/notification_type.dart';
import 'package:dajajati/features/notifications/data/models/notification_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'popup_model.g.dart';

@JsonSerializable()
class PopupModel {
  final int? id;
  final String? title;
  final String? body;
  final String? buttonText;
  final String? targetPage;
  final String? imageUrl;
  final NotificationType? type;
  final NotificationPaylodModel? data;

  PopupModel({
    this.id,
    this.title,
    this.body,
    this.buttonText,
    this.targetPage,
    this.imageUrl,
    this.type,
    this.data,
  });

  factory PopupModel.fromJson(Map<String, dynamic> json) =>
      _$PopupModelFromJson(json);

  Map<String, dynamic> toJson() => _$PopupModelToJson(this);
}
