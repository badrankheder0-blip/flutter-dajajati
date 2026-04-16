import 'package:json_annotation/json_annotation.dart';

part 'notification_count_model.g.dart';

@JsonSerializable()
class NotificationCountModel {
  final int? count;

  NotificationCountModel({this.count});

  factory NotificationCountModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationCountModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationCountModelToJson(this);
}
