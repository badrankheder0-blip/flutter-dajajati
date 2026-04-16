import 'package:json_annotation/json_annotation.dart';

part 'edit_profile_params.g.dart';

@JsonSerializable()
class EditProfileParams {
  final String name;
  final String? email;

  EditProfileParams({required this.name, this.email});

  factory EditProfileParams.fromJson(Map<String, dynamic> json) =>
      _$EditProfileParamsFromJson(json);

  Map<String, dynamic> toJson() => _$EditProfileParamsToJson(this);
}
