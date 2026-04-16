import 'package:json_annotation/json_annotation.dart';

part 'ai_rate_params.g.dart';

@JsonSerializable(includeIfNull: false)
class AiRateParams {
  final int? rating;
  final String? comment;

  AiRateParams({this.rating, this.comment});

  factory AiRateParams.fromJson(Map<String, dynamic> json) =>
      _$AiRateParamsFromJson(json);

  Map<String, dynamic> toJson() => _$AiRateParamsToJson(this);
}
